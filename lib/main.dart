import 'package:flutter/material.dart';
import 'package:sololeveling/ui/screens/app_shell.dart';
import 'package:sololeveling/data/models/quest.dart';
import 'package:sololeveling/logic/quest_manager.dart';
import 'package:sololeveling/ui/screens/quest_notification.dart';

void main() {
  runApp(const SkillTreeApp());
}

class SkillTreeApp extends StatefulWidget {
  const SkillTreeApp({super.key});

  @override
  State<SkillTreeApp> createState() => _SkillTreeAppState();
}

class _SkillTreeAppState extends State<SkillTreeApp> {
  @override
  void initState() {
    super.initState();

    // Trigger Solo Leveling style notification on new quest
    QuestManager.onNewQuest = (Quest quest) {
      Future.microtask(() {
        Navigator.of(context).push(
          PageRouteBuilder(
            opaque: false,
            pageBuilder: (_, __, ___) => QuestNotification(quest: quest),
            transitionDuration: const Duration(milliseconds: 300),
          ),
        );
      });
    };

    // 🧪 TEMPORARY: Auto-trigger test quest after 1 sec
    Future.delayed(const Duration(seconds: 1), () {
      QuestManager.addQuest(
        Quest(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          title: 'Do 20 Pushups',
          description: 'Complete 20 pushups',
          xpReward: 50,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: false, // Ensure Material2 behavior

        // ✅ GLOBAL SOUND + SPLASH DISABLING
        splashFactory: NoSplash.splashFactory,
        highlightColor: Colors.transparent,
        splashColor: Colors.transparent,
        hoverColor: Colors.transparent,

        // 🔇 Buttons: Elevated, Text, Icon
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            splashFactory: NoSplash.splashFactory,
            overlayColor: Colors.transparent,
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            splashFactory: NoSplash.splashFactory,
            overlayColor: Colors.transparent,
          ),
        ),
        iconButtonTheme: IconButtonThemeData(
          style: ButtonStyle(
            splashFactory: NoSplash.splashFactory,
            overlayColor: MaterialStateProperty.all(Colors.transparent),
          ),
        ),
      ),
      home: const AppShell(),
    );
  }
}