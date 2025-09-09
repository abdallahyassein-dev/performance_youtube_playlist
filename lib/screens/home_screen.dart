// screens/home_screen.dart
import 'package:flutter/material.dart';
import '../models/task.dart';
import '../providers/task_notifier.dart';
import '../providers/change_notifier_provider.dart';
import '../widgets/task_stats_card.dart';
import '../widgets/task_list_view.dart';
import '../widgets/task_dialog.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late TaskNotifier _taskNotifier;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _taskNotifier = TaskNotifier();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _tabController = TabController(length: 3, vsync: this);
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _tabController.dispose();
    _taskNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: _buildBody(),
      floatingActionButton: _buildFloatingActionButtons(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: Text('Flutter DevTools Demo'),
      backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      actions: _buildAppBarActions(),
      bottom: _buildTabBar(),
    );
  }

  List<Widget> _buildAppBarActions() {
    return [
      IconButton(
        icon: Icon(Icons.analytics),
        onPressed: () => Navigator.pushNamed(context, '/analytics'),
      ),
      IconButton(
        icon: Icon(Icons.person),
        onPressed: () => Navigator.pushNamed(context, '/profile'),
      ),
      IconButton(
        icon: Icon(Icons.settings),
        onPressed: () => Navigator.pushNamed(context, '/settings'),
      ),
    ];
  }

  TabBar _buildTabBar() {
    return TabBar(
      controller: _tabController,
      tabs: [
        Tab(icon: Icon(Icons.list), text: 'All Tasks'),
        Tab(icon: Icon(Icons.pending), text: 'Pending'),
        Tab(icon: Icon(Icons.done), text: 'Completed'),
      ],
    );
  }

  Widget _buildBody() {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: ChangeNotifierProvider(
        create: (_) => _taskNotifier,
        child: Column(
          children: [
            TaskStatsCard(),
            Expanded(child: _buildTabBarView()),
          ],
        ),
      ),
    );
  }

  Widget _buildTabBarView() {
    return TabBarView(
      controller: _tabController,
      children: [
        TaskListView(tasks: _taskNotifier.tasks),
        TaskListView(tasks: _taskNotifier.pendingTasks),
        TaskListView(tasks: _taskNotifier.completedTasks),
      ],
    );
  }

  Widget _buildFloatingActionButtons() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        FloatingActionButton.small(
          heroTag: "sync",
          onPressed: () => _taskNotifier.syncWithServer(),
          child: Icon(Icons.sync),
          tooltip: 'Sync with server',
        ),
        SizedBox(height: 8),
        FloatingActionButton(
          heroTag: "add",
          onPressed: () => _showAddTaskDialog(),
          child: Icon(Icons.add),
          tooltip: 'Add new task',
        ),
      ],
    );
  }

  void _showAddTaskDialog() {
    showDialog(
      context: context,
      builder: (context) => TaskDialog(
        onSubmit: (title, description, priority) {
          final task = Task(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            title: title,
            description: description,
            isCompleted: false,
            createdAt: DateTime.now(),
            priority: priority,
          );
          _taskNotifier.addTask(task);
        },
      ),
    );
  }
}
