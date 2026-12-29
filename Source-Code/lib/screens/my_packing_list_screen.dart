import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'packing_screen.dart';

class MyPackingListScreen extends StatelessWidget {
  const MyPackingListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('My Packing List')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.backpack_outlined,
                size: 64,
                color: colorScheme.secondary,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Your list is ready to start',
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Choose a trail temperature to see what to pack.',
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.lg),
              FilledButton.icon(
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute<void>(
                      builder: (_) => const PackingScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.terrain),
                label: const Text('Start Packing'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
