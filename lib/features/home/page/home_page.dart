import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todolist/core/constants/blur_circle.dart';
import 'package:todolist/features/home/widgets/home_content.dart';
import 'package:todolist/features/home/widgets/home_empty.dart';
import 'package:todolist/features/home/widgets/home_error.dart';
import 'package:todolist/features/home/widgets/to_do_list_item.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive.dart';
import '../model/todo_model.dart';
import '../providers/todo_provider.dart';
import '../widgets/home_header.dart';
import '../widgets/task_header.dart';
import '../../add_project_screen/pages/add_task_page.dart';
import '../../todays_task/pages/todo_details_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TodoProvider>().loadTodos();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundWhite,
      body: const _HomeBackground(
        child: HomeContent(),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const AddTaskPage(),
            ),
          );
        },
        backgroundColor: AppColors.primaryPurple,
        child: const Icon(
          Icons.add,
          color: AppColors.backgroundWhite,
        ),
      ),
    );
  }

  // legacy helper removed
}



// Background layer extracted
class _HomeBackground extends StatelessWidget {
  final Widget child;
  const _HomeBackground({required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFFFFFFF),
                  Color(0xFFF8F6FF),
                  Color(0xFFFFFFFF),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          left: -80,
          top: Responsive.isMobile(context) ? 140 : 120,
          child: BlurCircle(
            diameter: Responsive.isMobile(context) ? 220 : 260,
            color: AppColors.dotBlue.withOpacity(0.5),
          ),
        ),
        Positioned(
          right: -60,
          bottom: Responsive.isMobile(context) ? 120 : 160,
          child: BlurCircle(
            diameter: Responsive.isMobile(context) ? 200 : 240,
            color: AppColors.dotYellow.withOpacity(0.45),
          ),
        ),
        Positioned(
          left: -40,
          bottom: 60,
          child: BlurCircle(
            diameter: 180,
            color: AppColors.dotPink.withOpacity(0.35),
          ),
        ),
        SafeArea(child: child),
      ],
    );
  }
}










