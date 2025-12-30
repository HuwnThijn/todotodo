import 'package:flutter/material.dart';
import 'package:oziquitsmoking/core/theme/colors.dart';

import '../../../core/contants/contant.dart';
import '../../../data/models/task_model.dart';
import '../../../domain/usecases/task_usecases_controller.dart';
import '../widgets/task_card_widget.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  final taskController = TaskUsecasesController();

  List<TaskModel> todayTasks = [];
  
  @override
  void initState() {
    super.initState();
    _loadTodayTasks();
  }

  Future<void> _loadTodayTasks() async {
    final tasks = await taskController.getAllTasks();
    final today = DateTime.now();
    todayTasks = tasks.where((t) {
      if (t.deadline != null) {
        return t.deadline!.year == today.year &&
            t.deadline!.month == today.month &&
            t.deadline!.day == today.day;
      }
      if (t.startTime != null) {
        return t.startTime!.year == today.year &&
            t.startTime!.month == today.month &&
            t.startTime!.day == today.day;
      }
      return false;
    }).toList();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildOverview(context),
          const SizedBox(height: 10),
          _buildTodayTasks(context),
        ],
      ),
    );
  }

  Widget _buildOverview(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(Constants.popupPaddingContent),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(Constants.itemRadius),
        boxShadow: [
          BoxShadow(
            color: AppColors.backgroundDark.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(Constants.popupPaddingContent),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: AppColors.gradientColorsSub),
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(Constants.itemRadius),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tổng quan tháng ${DateTime.now().month}/${DateTime.now().year}',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.backgroundLight.withOpacity(.85),
                    fontSize: 12,
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Tuyệt vời!',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: AppColors.backgroundLight,
                          fontSize: 32,
                        ),
                      ),
                    ),
                    Text(
                      '85%',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppColors.backgroundLight,
                        fontSize: 32,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                LinearProgressIndicator(
                  value: 0.85,
                  borderRadius: BorderRadius.circular(200),
                  minHeight: 10,
                  backgroundColor: AppColors.backgroundLight.withOpacity(0.3),
                  valueColor: AlwaysStoppedAnimation<Color>(
                    AppColors.backgroundLight,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(Constants.popupPaddingContent),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildStatisticItem(
                  '45',
                  'Đã hoàn thành',
                  Icons.done_all_rounded,
                ),

                _buildStatisticItem('12', 'Đang chờ', Icons.pending_rounded),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatisticItem(String title, String value, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 28, color: AppColors.primary),
        SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$title Tác vụ',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              value,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w400),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTodayTasks(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: Constants.popupPaddingContent),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Tác vụ hôm nay',
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
              GestureDetector(
                onTap: () {
                  print('object');
                },
                child: Text(
                  'Xem tất cả',
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: AppColors.primary),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: todayTasks.length,
            itemBuilder: (context, index) {
              final task = todayTasks[index];
              return ;
            },
          ),
        ],
      ),
    );
  }
}
