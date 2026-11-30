import 'package:first_project_usama/features/home/components/home_controller.dart';
import 'package:first_project_usama/features/tasks/components/tasks_controller.dart';
import 'package:flutter/material.dart';
import 'package:first_project_usama/core/components/task_item_widget.dart';
import 'package:provider/provider.dart';

class SliverTaskListWidget extends StatelessWidget {
  const SliverTaskListWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<TasksController>(
      builder: (context, TasksController controller, child) {
        return controller.tasks.isEmpty
            ? SliverToBoxAdapter(
                child: Center(
                  child: Text(
                    'No Data',
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                ),
              )
            : SliverPadding(
                padding: EdgeInsets.only(bottom: 60),
                sliver: SliverList.separated(
                  itemCount: controller.tasks.length,
                  itemBuilder: (context, index) {
                    return TaskItemWidget(
                      model: controller.tasks[index],
                      onTap: (bool? value) =>
                          controller.doneTasks(value, index),
                      onDelete: (int id) {
                        controller.deleteTask(id);
                      },
                      onEdit: () {
                        controller.loadTasks();
                      },
                    );
                  },
                  separatorBuilder: (BuildContext context, int index) =>
                      SizedBox(height: 8),
                ),
              );
      },
    );
  }
}
