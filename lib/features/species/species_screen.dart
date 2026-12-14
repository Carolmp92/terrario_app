import 'package:material_ui/material_ui.dart';
import 'package:terrario_app/shared/widgets/app_header.dart';
import 'package:terrario_app/shared/widgets/species_card.dart';

class _SampleSpecies {
  const _SampleSpecies(this.name, this.scientificName, this.group, this.icon);

  final String name;
  final String scientificName;
  final String group;
  final IconData icon;
}

// Datos de ejemplo. En la Actividad 2 vendrán de la base de datos local.
const _species = [
  _SampleSpecies(
      'Dragón barbudo', 'Pogona vitticeps', 'Reptil', Icons.pets),
  _SampleSpecies(
      'Ajolote', 'Ambystoma mexicanum', 'Anfibio', Icons.water_drop),
  _SampleSpecies(
      'Tarántula rosa', 'Grammostola rosea', 'Artrópodo', Icons.bug_report),
];

class SpeciesScreen extends StatelessWidget {
  const SpeciesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const AppHeader(
          title: 'Especies',
          subtitle: 'Fichas de cuidados',
        ),
        Expanded(
          child: ListView.builder(
            itemCount: _species.length,
            itemBuilder: (context, index) {
              final s = _species[index];
              return SpeciesCard(
                name: s.name,
                scientificName: s.scientificName,
                group: s.group,
                icon: s.icon,
              );
            },
          ),
        ),
      ],
    );
  }
}