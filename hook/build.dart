// Copyright 2024 the fasttext_flutter authors. Apache-2.0 license.
// Build hook: compiles fastText C++ sources + our C wrapper into a shared lib.
// ignore_for_file: avoid_print, cascade_invocations

import 'dart:io';
import 'package:code_assets/code_assets.dart';
import 'package:hooks/hooks.dart';
import 'package:native_toolchain_c/native_toolchain_c.dart';
import 'package:logging/logging.dart';

void main(List<String> args) async {
  await build(args, (input, output) async {
    final packageName = input.packageName;

    // Gather all fastText C++ sources from src/third_party/fasttext/
    final srcDir = Directory.fromUri(
        input.packageRoot.resolve('src/third_party/fasttext/'));
    final fastTextSources = srcDir
        .listSync()
        .whereType<File>()
        .where((f) => f.path.endsWith('.cc'))
        .map((f) => 'src/third_party/fasttext/${f.uri.pathSegments.last}')
        .toList();

    final cbuilder = CBuilder.library(
      name: packageName,
      assetName: '${packageName}_bindings_generated.dart',
      sources: [
        'src/fasttext_api.cpp',
        ...fastTextSources,
      ],
      includes: [
        'src',
        'src/third_party/fasttext',
      ],
      flags: [
        // C++ standard
        '-std=c++17',
        // Optimise for size (important for mobile)
        '-Os',
        '-DNDEBUG',
        // Hide internal symbols
        if (!input.config.code.targetOS.toString().contains('windows'))
          '-fvisibility=hidden',
        // fastText needs math library on some platforms
        if (input.config.code.targetOS == OS.android ||
            input.config.code.targetOS == OS.linux)
          '-lm',
      ],
      language: Language.cpp,
    );

    await cbuilder.run(
      input: input,
      output: output,
      logger: Logger('')
        ..level = Level.ALL
        ..onRecord.listen((record) => print(record.message)),
    );
  });
}
