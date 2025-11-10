import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/player_viewmodel.dart';
import '../../models/exercise.dart';
import '../../services/midi_player_service.dart';
import '../widgets/player_controls.dart';

/// Screen for playing an exercise
class PlayerScreen extends StatefulWidget {
  final Exercise? exercise;

  const PlayerScreen({super.key, this.exercise});

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  bool _showInstructions = true;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final viewModel = context.read<PlayerViewModel>();

      if (!viewModel.isInitialized) {
        try {
          await viewModel.initialize();
        } catch (e) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Failed to initialize player: $e')),
            );
          }
        }
      }

      if (widget.exercise != null) {
        try {
          await viewModel.loadExercise(widget.exercise!);
        } catch (e) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Failed to load exercise: $e')),
            );
          }
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Consumer<PlayerViewModel>(
          builder: (context, viewModel, child) {
            return Text(viewModel.currentExercise?.name ?? 'Player');
          },
        ),
      ),
      body: Consumer<PlayerViewModel>(
        builder: (context, viewModel, child) {
          final exercise = viewModel.currentExercise;

          if (exercise == null) {
            return const Center(
              child: Text('No exercise loaded'),
            );
          }

          return Column(
            children: [
              // Instructions panel
              if (_showInstructions)
                Container(
                  width: double.infinity,
                  color: Theme.of(context).primaryColor.withOpacity(0.1),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Instructions',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () {
                              setState(() {
                                _showInstructions = false;
                              });
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        exercise.instructions,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ],
                  ),
                ),

              // Exercise info
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text(
                      exercise.name,
                      style: Theme.of(context).textTheme.headlineSmall,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      exercise.description,
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    if (!_showInstructions) ...[
                      const SizedBox(height: 8),
                      TextButton.icon(
                        onPressed: () {
                          setState(() {
                            _showInstructions = true;
                          });
                        },
                        icon: const Icon(Icons.info_outline),
                        label: const Text('Show Instructions'),
                      ),
                    ],
                  ],
                ),
              ),

              const Spacer(),

              // Virtual keyboard placeholder
              Container(
                height: 200,
                margin: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey[400]!),
                ),
                child: const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.piano, size: 48, color: Colors.grey),
                      SizedBox(height: 8),
                      Text(
                        'Virtual Keyboard',
                        style: TextStyle(color: Colors.grey),
                      ),
                      Text(
                        '(flutter_piano_pro integration)',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ),

              const Spacer(),

              // Player controls
              const PlayerControls(),

              const SizedBox(height: 32),
            ],
          );
        },
      ),
    );
  }
}
