import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    required this.onStartPacking,
    required this.onOpenPackingList,
    super.key,
  });

  final VoidCallback onStartPacking;
  final VoidCallback onOpenPackingList;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.terrain, size: 72, color: colorScheme.primary),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Altitude Pack',
                    style: Theme.of(context).textTheme.headlineLarge,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    'Plan what to wear on your next mountain trip with '
                    'temperature-based packing recommendations.',
                    style: Theme.of(context).textTheme.bodyLarge,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: onStartPacking,
                      icon: const Icon(Icons.terrain),
                      label: const Text('Start Packing'),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: onOpenPackingList,
                      icon: const Icon(Icons.checklist),
                      label: const Text('My Packing List'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
