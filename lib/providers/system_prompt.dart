import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'system_prompt.g.dart';


@riverpod
Future<String> systemPrompt (Ref ref)=>rootBundle.loadString('assets/system_prompt.md');
