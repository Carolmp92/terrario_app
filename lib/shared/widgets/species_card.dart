import 'package:material_ui/material_ui.dart';
import 'package:terrario_app/core/theme/app_theme.dart';

/// Tarjeta reutilizable que representa una especie.
class SpeciesCard extends StatelessWidget {
  const SpeciesCard({
    super.key,
    required this.name,
    required this.scientificName,
    required this.group,
    required this.icon,
  });

  final String name;
  final String scientificName;
  final String group;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: AppSpacing.m,
        vertical: AppSpacing.s,
      ),
      child: ListTile(
        leading: Icon(icon, color: theme.colorScheme.primary),
        title: Text(name, style: theme.textTheme.titleMedium),
        subtitle: Text('$scientificName · $group'),
      ),
    );
  }
}