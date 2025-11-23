import 'package:flutter/material.dart';
import 'package:unity_apps_generator/features/prompt/widgets/prompt_page_content.dart';

class PromptPage extends StatelessWidget {
  const PromptPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: PromptPageContent());
  }
}
