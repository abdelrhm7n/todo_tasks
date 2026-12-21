import  'package:first_project_usama/core/constants/app_sizes.dart';
import 'package:first_project_usama/core/widgets/custom_text_form_field.dart';
import 'package:first_project_usama/features/add_task/components/add_task_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddTask extends StatelessWidget {
  const AddTask({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<AddTaskController>(
      create: (BuildContext context) => AddTaskController(),
      builder: (context, child) {
        return Scaffold(
          appBar: AppBar(title: Text('New Task')),
          body: SafeArea(
            child: Padding(
              padding:  EdgeInsets.symmetric(
                horizontal: AppSizes.pw16,
                vertical: AppSizes.ph8,
              ),
              child: Consumer<AddTaskController>(
                builder: (context, AddTaskController controller, child) {
                  return Form(
                    key: controller.key,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomTextFormField(
                          controller: controller.newTaskController,
                          hintText: 'Finish UI design for login screen',
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Please Enter Your Task';
                            }
                            return null;
                          },
                          title: 'Task Name',
                        ),
                        SizedBox(height: AppSizes.h10),
                        CustomTextFormField(
                          controller: controller.descriptionController,
                          hintText:
                              'Finish onboarding UI and hand off to devs by Thursday.',
                          maxLines: 5,
                          title: 'Task Description',
                        ),
                        SizedBox(height: AppSizes.h10),
                        Row(
                          children: [
                            Text(
                              'High Priority',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: AppSizes.sp16,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            Spacer(),
                            Consumer<AddTaskController>(
                              builder: (context, value, child) {
                                return Switch(
                                  value: value.highPriority,
                                  onChanged: (value) {
                                    controller.toggle(value);
                                  },
                                  activeTrackColor: Color(0XFF15B86C),
                                );
                              },
                            ),
                          ],
                        ),
                        Spacer(),
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0XFF15B86C),
                            foregroundColor: Color(0xffFFFCFC),
                            fixedSize: Size(
                              MediaQuery.of(context).size.width,
                              AppSizes.h40,
                            ),
                          ),
                          onPressed: () async {
                            context.read<AddTaskController>().addTask(context);
                          },
                          label: Text(
                            'Add Task',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: AppSizes.sp16,
                            ),
                          ),
                          icon: Icon(Icons.add),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
