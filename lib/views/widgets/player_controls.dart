import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/player_viewmodel.dart';
import '../../services/midi_player_service.dart';

/// Reusable player control widget with play/pause/stop buttons and settings
class PlayerControls extends StatelessWidget {
  const PlayerControls({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<PlayerViewModel>(
      builder: (context, viewModel, child) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Tempo control
              Row(
                children: [
                  const Icon(Icons.speed, size: 20),
                  const SizedBox(width: 8),
                  const Text('Tempo:'),
                  Expanded(
                    child: Slider(
                      value: viewModel.tempo,
                      min: 0.5,
                      max: 2.0,
                      divisions: 30,
                      label: '${(viewModel.tempo * 100).round()}%',
                      onChanged: (value) => viewModel.setTempo(value),
                    ),
                  ),
                  SizedBox(
                    width: 50,
                    child: Text(
                      '${(viewModel.tempo * 100).round()}%',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
              ),

              // Transpose control
              Row(
                children: [
                  const Icon(Icons.music_note, size: 20),
                  const SizedBox(width: 8),
                  const Text('Key:'),
                  Expanded(
                    child: Slider(
                      value: viewModel.transpose.toDouble(),
                      min: -12,
                      max: 12,
                      divisions: 24,
                      label: '${viewModel.transpose >= 0 ? '+' : ''}${viewModel.transpose}',
                      onChanged: (value) =>
                          viewModel.setTranspose(value.round()),
                    ),
                  ),
                  SizedBox(
                    width: 50,
                    child: Text(
                      '${viewModel.transpose >= 0 ? '+' : ''}${viewModel.transpose}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
              ),

              // Volume control
              Row(
                children: [
                  const Icon(Icons.volume_up, size: 20),
                  const SizedBox(width: 8),
                  const Text('Volume:'),
                  Expanded(
                    child: Slider(
                      value: viewModel.volume,
                      min: 0.0,
                      max: 1.0,
                      divisions: 100,
                      label: '${(viewModel.volume * 100).round()}%',
                      onChanged: (value) => viewModel.setVolume(value),
                    ),
                  ),
                  SizedBox(
                    width: 50,
                    child: Text(
                      '${(viewModel.volume * 100).round()}%',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Playback buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Stop button
                  IconButton(
                    icon: const Icon(Icons.stop),
                    iconSize: 32,
                    onPressed: viewModel.playbackState != PlaybackState.stopped
                        ? () => viewModel.stop()
                        : null,
                  ),

                  const SizedBox(width: 24),

                  // Play/Pause button
                  Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: Icon(
                        viewModel.playbackState == PlaybackState.playing
                            ? Icons.pause
                            : Icons.play_arrow,
                      ),
                      iconSize: 48,
                      color: Colors.white,
                      onPressed: () {
                        if (viewModel.playbackState == PlaybackState.playing) {
                          viewModel.pause();
                        } else {
                          viewModel.play();
                        }
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
