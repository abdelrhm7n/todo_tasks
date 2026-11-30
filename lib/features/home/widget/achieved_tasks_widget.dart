import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../tasks/components/tasks_controller.dart';

class AchievedTasksWidget extends StatelessWidget {
  const AchievedTasksWidget({
    super.key,

  });

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Consumer<TasksController>(
      builder:  (context,TasksController controller, child) {
        return Container(
          height: 70,
          width: double.infinity,
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: theme.colorScheme.primaryContainer
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Achieved Tasks', style: theme.textTheme.titleMedium),
                  SizedBox(height: 4),
                  Text(
                    '${controller.totalDoneTasks} Out of ${controller.allTasks} Done',
                    style: theme.textTheme.titleSmall,
                  ),
                ],
              ),
              Stack(
                alignment: Alignment.center,
                children: [
                  Transform.rotate(
                    angle: -pi / 2,

                    child: SizedBox(
                      height: 48,
                      width: 48,
                      child: CircularProgressIndicator(
                        value:controller.percent,
                        valueColor: AlwaysStoppedAnimation(Color(0xff15b86c)),
                        backgroundColor: Color(0xff6d6d6d),
                      ),
                    ),
                  ),
                  Text(
                    '${(controller.percent * 100).toInt()}%',
                    style: theme.textTheme.titleMedium,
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
