import 'package:colorist/providers/gemini.dart';
import 'package:colorist/services/gemini_chat_service.dart';
import 'package:flutter/material.dart';

import 'package:colorist_ui/colorist_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() async {
  runApp(ProviderScope(child: MainApp()));
}

class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final model = ref.watch(geminiModelProvider);

    final conversationState = ref.watch(conversationStateProvider);



    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: model.when(data: (data)=> MainScreen(
        conversationState: conversationState,
        notifyColorSelection: (color){
          ref.read(geminiChatServiceProvider).notifyColorSelection(color);
        },
        sendMessage: (text) {
          ref.read(geminiChatServiceProvider).sendMessage(text);
        },
      ),
    loading: ()=>LoadingScreen(message: 'Bhanu Working on  Gemini model'),
        error: (err,st)=>ErrorScreen(error: err)

      ),

    );
  }

  }