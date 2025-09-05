import 'dart:math';
import 'package:easychinese_app/core/extensions/num.dart';
import 'package:easychinese_app/data/models/user_progress/user_progress.dart';
import 'package:easychinese_app/presentation/providers/app_state.dart';
import 'package:easychinese_app/presentation/providers/user_progress_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LearnScreen extends ConsumerStatefulWidget {
  const LearnScreen({super.key});

  @override
  ConsumerState<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends ConsumerState<LearnScreen> {
  @override
  Widget build(BuildContext context) {
    final progressService = ref.watch(userProgressHiveProvider.notifier);
    final userProgressHive = ref.watch(userProgressHiveProvider);
    final appState = ref.watch(appStateProvider.notifier);
    return Scaffold(
      appBar: AppBar(title: Text("Điểm: ${userProgressHive?.secondsSpent}")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () async {
                progressService.getLesson('1');
              },
              child: Text("Get", style: TextStyle(fontSize: 16)),
            ),
            ElevatedButton(
              onPressed: () async {
                progressService.updateLesson(
                  '1',
                  UserProgress(
                    lessonId: '1',
                    score: 900,
                    secondsSpent: Random().nextInt(1000),
                    updatedAt: DateTime.now(),
                  ),
                );
              },
              child: Text("Update", style: TextStyle(fontSize: 16)),
            ),
            ElevatedButton(
              onPressed: () async {
                appState.toggleTheme();
              },
              child: Text("Toggle Theme", style: TextStyle(fontSize: 16)),
            ),
            10.s.heightBox,
            Text("Learn page", style: TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
