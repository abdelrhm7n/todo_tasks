import 'dart:io';
import 'package:first_project_usama/core/constants/app_sizes.dart';
import 'package:first_project_usama/features/add_task/add_task.dart';
import 'package:first_project_usama/features/home/components/home_controller.dart';
import 'package:first_project_usama/features/home/widget/achieved_tasks_widget.dart';
import 'package:first_project_usama/features/home/widget/high_priority_tasks_widgets.dart';
import 'package:first_project_usama/features/home/widget/sliver_task_list_widget.dart';
import 'package:first_project_usama/features/tasks/components/tasks_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return ChangeNotifierProvider<HomeController>(
      create: (_) => HomeController()..init(),
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.all(AppSizes.pw16),
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Selector<HomeController, String?>(
                          selector: (context, HomeController controller) =>
                              controller.userImagePath,
                          builder:
                              (
                                BuildContext context,
                                String? userImagePath,
                                Widget? child,
                              ) {
                                return CircleAvatar(
                                  backgroundImage: userImagePath == null
                                      ? AssetImage('assets/person.png')
                                      : FileImage(File(userImagePath)),
                                  radius: 22,
                                );
                              },
                        ),
                        SizedBox(width: AppSizes.w8),
                        Selector<HomeController, String?>(
                          selector: (context, HomeController controller) =>
                              controller.username,
                          builder:
                              (
                                BuildContext context,
                                String? username,
                                Widget? child,
                              ) {
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Good Evening, $username',
                                      style: theme.textTheme.titleMedium,
                                    ),
                                    Text(
                                      'One task at a time.One step closer.',
                                      style: theme.textTheme.titleSmall,
                                    ),
                                  ],
                                );
                              },
                        ),
                      ],
                    ),
                    SizedBox(height: AppSizes.h16),
                    Text(
                      'Yuhuu ,Your work Is ',
                      style: theme.textTheme.displayLarge!.copyWith(
                        fontSize: 32,
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          'almost done !  ',
                          style: theme.textTheme.displayLarge,
                        ),
                        SizedBox(width: AppSizes.w4),
                        SvgPicture.asset("assets/waving-hand.svg"),
                      ],
                    ),
                    SizedBox(height: AppSizes.h16),
                    AchievedTasksWidget(),
                    SizedBox(height: AppSizes.h16),
                    HighPriorityTasksWidgets(),
                    SizedBox(height: AppSizes.h16),

                    Padding(
                      padding: EdgeInsets.all(AppSizes.pw8),
                      child: Text(
                        'My Tasks',
                        style: theme.textTheme.labelLarge,
                      ),
                    ),
                  ],
                ),
              ),
              SliverTaskListWidget(),
            ],
          ),
        ),
        floatingActionButton: SizedBox(
          height: AppSizes.h44,
          child: Builder(
            builder: (BuildContext contextController) {
              return FloatingActionButton.extended(
                onPressed: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return AddTask();
                      },
                    ),
                  );
                  if (result != null && result) {
                    contextController.read<TasksController>().init();
                  }
                },
                label: Text(
                  'Add To Task',
                  style: TextStyle(fontSize: AppSizes.sp14),
                ),
                icon: Icon(Icons.add),
                backgroundColor: Color(0xff15B86C),
                foregroundColor: Color(0xffFFFCFC),
              );
            },
          ),
        ),
      ),
    );
  }
}
