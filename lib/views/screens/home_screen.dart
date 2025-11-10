import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../viewmodels/home_viewmodel.dart';
import '../../config/router.dart';
import '../../models/exercise.dart';

/// Home screen showing exercises and flows
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    // Load content on init
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeViewModel>().loadContent();
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vocal Trainer'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () => context.push(AppRoutes.history),
            tooltip: 'History',
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => context.push(AppRoutes.settings),
            tooltip: 'Settings',
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Exercises', icon: Icon(Icons.music_note)),
            Tab(text: 'Flows', icon: Icon(Icons.playlist_play)),
          ],
        ),
      ),
      body: Consumer<HomeViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (viewModel.error != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(viewModel.error!),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: viewModel.loadContent,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          return Column(
            children: [
              // Search bar
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: viewModel.searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: viewModel.clearSearch,
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onChanged: viewModel.setSearchQuery,
                ),
              ),
              // Content
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildExercisesList(viewModel),
                    _buildFlowsList(viewModel),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildExercisesList(HomeViewModel viewModel) {
    final exercises = viewModel.filteredExercises;

    if (exercises.isEmpty) {
      return const Center(
        child: Text('No exercises found'),
      );
    }

    return RefreshIndicator(
      onRefresh: viewModel.refresh,
      child: ListView.builder(
        itemCount: exercises.length,
        padding: const EdgeInsets.all(8),
        itemBuilder: (context, index) {
          final exercise = exercises[index];
          return _buildExerciseCard(exercise);
        },
      ),
    );
  }

  Widget _buildExerciseCard(Exercise exercise) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: ListTile(
        leading: CircleAvatar(
          child: Icon(_getCategoryIcon(exercise.category)),
        ),
        title: Text(exercise.name),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(exercise.description),
            const SizedBox(height: 4),
            Row(
              children: [
                Chip(
                  label: Text(
                    _getDifficultyLabel(exercise.difficulty),
                    style: const TextStyle(fontSize: 11),
                  ),
                  padding: EdgeInsets.zero,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                const SizedBox(width: 8),
                Text(
                  '${exercise.durationSeconds ~/ 60}m ${exercise.durationSeconds % 60}s',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ],
        ),
        isThreeLine: true,
        trailing: const Icon(Icons.play_arrow),
        onTap: () => context.push(AppRoutes.player, extra: exercise),
      ),
    );
  }

  Widget _buildFlowsList(HomeViewModel viewModel) {
    final flows = viewModel.filteredFlows;

    if (flows.isEmpty) {
      return const Center(
        child: Text('No flows found'),
      );
    }

    return RefreshIndicator(
      onRefresh: viewModel.refresh,
      child: ListView.builder(
        itemCount: flows.length,
        padding: const EdgeInsets.all(8),
        itemBuilder: (context, index) {
          final flow = flows[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.playlist_play),
              ),
              title: Text(flow.name),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(flow.description),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Chip(
                        label: Text(
                          _getDifficultyLabel(flow.difficulty),
                          style: const TextStyle(fontSize: 11),
                        ),
                        padding: EdgeInsets.zero,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '~${flow.estimatedDurationMinutes}min',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${flow.exerciseIds.length} exercises',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ],
              ),
              isThreeLine: true,
              trailing: const Icon(Icons.play_arrow),
              onTap: () {
                // TODO: Navigate to flow player
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Flow player coming soon!')),
                );
              },
            ),
          );
        },
      ),
    );
  }

  IconData _getCategoryIcon(ExerciseCategory category) {
    switch (category) {
      case ExerciseCategory.warmup:
        return Icons.wb_sunny;
      case ExerciseCategory.breathing:
        return Icons.air;
      case ExerciseCategory.scales:
        return Icons.stairs;
      case ExerciseCategory.intervals:
        return Icons.show_chart;
      case ExerciseCategory.agility:
        return Icons.speed;
      case ExerciseCategory.range:
        return Icons.height;
      case ExerciseCategory.resonance:
        return Icons.graphic_eq;
      case ExerciseCategory.articulation:
        return Icons.record_voice_over;
    }
  }

  String _getDifficultyLabel(ExerciseDifficulty difficulty) {
    switch (difficulty) {
      case ExerciseDifficulty.beginner:
        return 'Beginner';
      case ExerciseDifficulty.intermediate:
        return 'Intermediate';
      case ExerciseDifficulty.advanced:
        return 'Advanced';
      case ExerciseDifficulty.expert:
        return 'Expert';
    }
  }
}
