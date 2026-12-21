import 'dart:io';
import 'package:first_project_usama/core/constants/app_sizes.dart';
import 'package:first_project_usama/core/service/hive_storage_manger.dart';
import 'package:first_project_usama/core/storage_key.dart';
import 'package:first_project_usama/core/theme/theme_controller.dart';
import 'package:first_project_usama/core/widgets/custom_svg_picture.dart';
import 'package:first_project_usama/features/profile/user_details_screen.dart';
import 'package:first_project_usama/features/tasks/components/tasks_controller.dart';
import 'package:first_project_usama/features/welcome/welcome_screen.dart';
import 'package:first_project_usama/models/task_model.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import '../../core/service/preferences_manger.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String username = '';
  String motivationQuote = '';
  String? userImagePath;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() async {
    setState(() {
      username = PreferencesManger().getString(StorageKey.username) ?? '';
      motivationQuote =
          PreferencesManger().getString(StorageKey.motivationQuote) ??
          'One task at a time. One step closer.';
      userImagePath = PreferencesManger().getString('user_image');
    });
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Padding(
      padding:  EdgeInsets.all(AppSizes.pw12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(child: Text('My Profile', style: theme.textTheme.labelLarge)),
          SizedBox(height: AppSizes.h25),
          Center(
            child: Column(
              children: [
                Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    CircleAvatar(
                      radius: AppSizes.r60,
                      backgroundColor: Colors.transparent,
                      backgroundImage: userImagePath == null
                          ? AssetImage('assets/person.png')
                          : FileImage(File(userImagePath!)),
                    ),
                    GestureDetector(
                      onTap: () {
                        showImageSourceDialog(context, (XFile file) {
                          _saveImage(file);
                          setState(() {
                            userImagePath=file.path;
                          });
                        });
                      },
                      child: Container(
                        height: AppSizes.h45,
                        width: AppSizes.w45,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(AppSizes.r16),
                          color: theme.colorScheme.primaryContainer,
                        ),
                        child: Icon(Icons.camera_alt),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: AppSizes.h6),
                Text(username, style: theme.textTheme.labelLarge),
                Text(motivationQuote, style: theme.textTheme.titleSmall),
              ],
            ),
          ),
          SizedBox(height: AppSizes.ph20),
          Text(
            'Profile Info',
            style: theme.textTheme.labelLarge!.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: AppSizes.h25),
          ListTile(
            onTap: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => UserDetailsScreen(
                    username: username,
                    motivationQuote: motivationQuote,
                  ),
                ),
              );
              if (result != null && result == true) _loadData();
            },
            title: Text('User Details'),
            leading: CustomSvgPicture(path: 'assets/profile.svg'),
            trailing: Icon(Icons.arrow_forward),
          ),
          Divider(color: Color(0xff6E6E6E), endIndent: 25, indent: 25),
          ListTile(
            title: Text('Dark Mode'),
            leading: CustomSvgPicture(path: 'assets/darkMode.svg'),
            trailing: ValueListenableBuilder(
              valueListenable: ThemeController.themeNotifier,
              builder: (context, value, child) {
                return Switch(
                  value: ThemeController.themeNotifier.value == ThemeMode.dark,
                  onChanged: (newValue) async {
                    ThemeController.toggleTheme();
                  },
                  activeThumbColor: Color(0xff15B86C),
                );
              },
            ),
          ),
          Divider(
            color: Color(0xff6E6E6E),
            endIndent: 25,
            indent: 25,
            thickness: 1.25,
          ),
          ListTile(
            onTap: () async {
              PreferencesManger().remove(StorageKey.username);
              PreferencesManger().remove(StorageKey.motivationQuote);
              await HiveStorageManger().clear();
              context.read<TasksController>().clearTasks();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => WelcomeScreen()),
                (route) => false,
              );
            },
            title: Text('Log Out'),
            leading: CustomSvgPicture(path: 'assets/layout.svg'),
            trailing: Icon(Icons.arrow_forward),
          ),
        ],
      ),
    );
  }

  void _saveImage(XFile file) async {
    final appDir = await getApplicationDocumentsDirectory();
    final imageSource = await File(
      file.path,
    ).copy("${appDir.path}/${file.name}");
    PreferencesManger().setString('user_image', imageSource.path);
  }
}

void showImageSourceDialog(BuildContext context, Function(XFile) selectedFile) {
  showDialog(
    context: context,
    builder: (context) {
      return SimpleDialog(
        title: Text(
          'Choose Image Source',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        children: [
          SimpleDialogOption(
            onPressed: () async {
              Navigator.pop(context);
              XFile? image = await ImagePicker().pickImage(
                source: ImageSource.camera,
              );
              if (image != null) {
                selectedFile(image);
              }
            },
            child: Text('Camera'),
          ),
          SimpleDialogOption(
            onPressed: () async {
              Navigator.pop(context);
              XFile? image = await ImagePicker().pickImage(
                source: ImageSource.gallery,
              );
              if (image != null) {
                selectedFile(image);
              }
            },
            child: Text('Gallery'),
          ),
        ],
      );
    },
  );
}
