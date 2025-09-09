// widgets/task_list_view.dart
import 'package:flutter/material.dart';
import '../models/task.dart';
import '../providers/task_notifier.dart';
import '../providers/change_notifier_provider.dart';
import 'task_tile.dart';
import 'task_dialog.dart';

class TaskListView extends StatelessWidget {
  final List<Task> tasks;

  const TaskListView({Key? key, required this.tasks}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<TaskNotifier>(
      builder: (context, taskNotifier, child) {
        if (taskNotifier.isLoading) {
          return _buildLoadingState();
        }

        if (taskNotifier.error != null) {
          return _buildErrorState(taskNotifier);
        }

        if (tasks.isEmpty) {
          return _buildEmptyState(context);
        }

        return _buildTaskList(taskNotifier);
      },
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text('Loading tasks...'),
        ],
      ),
    );
  }

  Widget _buildErrorState(TaskNotifier taskNotifier) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error, size: 64, color: Colors.red),
          SizedBox(height: 16),
          Text(
            taskNotifier.error!,
            style: TextStyle(color: Colors.red),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => taskNotifier.loadTasks(),
            child: Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.inbox, size: 64, color: Colors.grey),
          SizedBox(height: 16),
          Text(
            'No tasks found',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          Text('Tap the + button to add a new task'),
        ],
      ),
    );
  }

  Widget _buildTaskList(TaskNotifier taskNotifier) {
    return ListView.builder(
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];
        return TaskTile(
          task: task,
          onToggle: () => taskNotifier.toggleTaskCompletion(task.id),
          onDelete: () => taskNotifier.deleteTask(task.id),
          onEdit: () => _showEditTaskDialog(context, task, taskNotifier),
        );
      },
    );
  }

  void _showEditTaskDialog(
    BuildContext context,
    Task task,
    TaskNotifier taskNotifier,
  ) {
    showDialog(
      context: context,
      builder: (context) => TaskDialog(
        task: task,
        onSubmit: (title, description, priority) {
          final updatedTask = task.copyWith(
            title: title,
            description: description,
            priority: priority,
          );
          taskNotifier.updateTask(updatedTask);
        },
      ),
    );
  }
}
