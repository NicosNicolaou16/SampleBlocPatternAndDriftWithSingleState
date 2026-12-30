import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/data/models/galaxies/galaxies_data_model.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/utils/alerts_dialog/alerts_dialog.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/utils/get_it_dependencies_injection.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/views/galaxies_screen/galaxies_bloc/galaxies_bloc.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/views/galaxies_screen/galaxies_bloc/galaxies_events.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/views/galaxies_screen/galaxies_bloc/galaxies_states.dart';

import '../galaxy_details_screen/galaxy_details_screen.dart';

class GalaxiesScreen extends StatefulWidget {
  const GalaxiesScreen({super.key});

  @override
  State<GalaxiesScreen> createState() => _GalaxiesScreenState();
}

class _GalaxiesScreenState extends State<GalaxiesScreen> {
  final GalaxiesBloc _galaxiesBloc = getIt.get<GalaxiesBloc>();

  @override
  void initState() {
    _init(context);
    super.initState();
  }

  void _init(BuildContext context) {
    _galaxiesBloc.add(GalaxiesFetchData());
    _galaxiesBloc.add(GalaxiesFromLocalDatabase());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        forceMaterialTransparency: true,
        title: const Text(
          "Galaxies List",
          style: TextStyle(
            fontSize: 21,
          ),
        ),
      ),
      body: BlocProvider(
        create: (_) => _galaxiesBloc,
        child: BlocConsumer<GalaxiesBloc, GalaxiesStates>(
          listener: (context, state) {
            if (state.galaxiesStatus == GalaxiesStatus.error) {
              AlertsDialog.showAlertDialog(state.error ?? "", context);
            }
          },
          builder: (context, state) {
            return _states(state, context);
          },
        ),
      ),
    );
  }

  Widget _states(GalaxiesStates state, BuildContext context) {
    if (state.galaxiesStatus == GalaxiesStatus.loaded) {
      return _mainView(state, context);
    } else if (state.galaxiesStatus == GalaxiesStatus.loading) {
      return Stack(
        children: [
          _mainView(state, context),
          const Center(
            child: CircularProgressIndicator(),
          ),
        ],
      );
    }
    return Stack(
      children: [
        _mainView(state, context),
      ],
    );
  }

  Widget _mainView(GalaxiesStates state, BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.only(
            top: 10,
            left: 3,
            right: 3,
          ),
          child: TextField(
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Searching...',
            ),
            onChanged: (value) {
              _galaxiesBloc.add(GalaxiesLocalSearch(value));
            },
          ),
        ),
        _listOfGalaxies(state.galaxiesDataModelList),
      ],
    );
  }

  Widget _listOfGalaxies(List<GalaxiesDataModel> galaxiesDataModelList) {
    return Expanded(
      child: ListView.builder(
          itemCount: galaxiesDataModelList.length,
          itemBuilder: (context, index) {
            GalaxiesDataModel galaxiesDataModel = galaxiesDataModelList[index];
            return _cardView(galaxiesDataModel);
          }),
    );
  }

  Widget _cardView(GalaxiesDataModel galaxiesDataModel) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => GalaxyDetailsScreen(
                galaxyId: galaxiesDataModel.galaxiesEntity.id ?? -1,
              )),
        );
      },
      child: Container(
        margin: const EdgeInsets.all(3),
        height: 150,
        width: double.infinity,
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0),
          ),
          color: Colors.grey,
          elevation: 9,
          child: Row(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(15),
                  bottomLeft: Radius.circular(15),
                ),
                child: CachedNetworkImage(
                  imageUrl: galaxiesDataModel.galaxiesEntity.image ?? "",
                  imageBuilder: (context, imageProvider) => Container(
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: imageProvider,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  placeholder: (context, url) =>
                  const CircularProgressIndicator(),
                  errorWidget: (context, url, error) => const Icon(Icons.image),
                  height: 150,
                  width: 150,
                ),
              ),
              const SizedBox(
                width: 15,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 200,
                    child: Text(
                      galaxiesDataModel.galaxiesEntity.name ?? "",
                      maxLines: 2,
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 17,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 200,
                    child: Text(
                      galaxiesDataModel.galaxiesEntity.galaxyType ?? "",
                      maxLines: 2,
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}