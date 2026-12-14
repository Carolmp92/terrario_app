import 'package:material_ui/material_ui.dart';
import 'package:terrario_app/core/theme/app_theme.dart';
import 'package:terrario_app/shared/widgets/app_header.dart';
import 'package:terrario_app/shared/widgets/species_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppHeader(
          title: 'Inicio',
          subtitle: 'Cuida a tus reptiles, anfibios y artrópodos',
        ),
        Padding(
          padding: const EdgeInsets.all(AppSpacing.m),
          child: Text(
            'Especie destacada',
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        const SpeciesCard(
          name: 'Ajolote',
          scientificName: 'Ambystoma mexicanum',
          group: 'Anfibio',
          icon: Icons.water_drop,
        ),
      ],
    );
  }
}