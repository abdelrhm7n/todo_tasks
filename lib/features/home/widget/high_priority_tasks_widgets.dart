import 'package:first_project_usama/core/widgets/custom_check_box.dart';
import 'package:first_project_usama/features/home/components/home_controller.dart';
import 'package:first_project_usama/features/tasks/components/tasks_controller.dart';
import 'package:first_project_usama/features/tasks/high_priority_screen.dart';
import 'package:first_project_usama/models/task_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class HighPriorityTasksWidgets extends StatelessWidget {
  const HighPriorityTasksWidgets({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Consumer<TasksController>(
      builder: (context, TasksController controller, child) {
        return Container(
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: theme.colorScheme.primaryContainer,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0, top: 8),
                      child: Text(
                        'High Priority Tasks',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color(0XFF15B86C),
                        ),
                      ),
                    ),
                    ...controller.tasks.reversed
                        .where((e) => e.isHighPriority)
                        .take(4)
                        .map((element) {
                          return Row(
                            children: [
                              CustomCheckBox(
                                value: element.isDone,
                                onChanged: (value) {
                                  final index = controller.tasks.indexWhere(
                                    (e) => e.id == element.id,
                                  );
                                  controller.doneTasks(value, index);
                                },
                              ),
                              Expanded(
                                child: Text(
                                  element.taskName,
                                  style: element.isDone
                                      ? theme.textTheme.titleLarge
                                      : theme
                                            .textTheme
                                            .titleMedium, // TextStyle(
                                ),
                              ),
                            ],
                          );
                        }),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return HighPriorityScreen();
                      },
                    ),
                  );
                  controller.init();
                },
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Container(
                    height: 56,
                    width: 48,
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: theme.colorScheme.primaryContainer,
                      border: Border.all(color: Color(0xff6E6E6E)),
                    ),
                    child: SvgPicture.asset(
                      'assets/arrow-up-right.svg',
                      height: 6,
                      width: 6,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
