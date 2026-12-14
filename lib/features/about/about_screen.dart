import 'package:material_ui/material_ui.dart';
import 'package:terrario_app/core/theme/app_theme.dart';
import 'package:terrario_app/shared/widgets/app_header.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppHeader(title: 'Acerca de'),
        Padding(
          padding: const EdgeInsets.all(AppSpacing.m),
          child: Text(
            'Terrario App\n\n'
            'Aplicación móvil para el cuidado de reptiles, anfibios y '
            'artrópodos. Desarrollada con Flutter.\n\n'
            'Versión 0.1.0',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }
}