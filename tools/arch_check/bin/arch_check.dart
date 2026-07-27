import 'dart:io';

import 'package:arch_check/arch_check.dart';
import 'package:yaml/yaml.dart';

/// Directories searched for member packages, relative to the workspace root.
const List<String> searchRoots = ['apps', 'packages'];

void main(List<String> args) {
  final root = Directory.current;
  final allViolations = <String>[];
  var checked = 0;

  for (final searchRoot in searchRoots) {
    final dir = Directory('${root.path}/$searchRoot');
    if (!dir.existsSync()) continue;

    for (final entity in dir.listSync()) {
      if (entity is! Directory) continue;

      final pubspec = File('${entity.path}/pubspec.yaml');
      if (!pubspec.existsSync()) continue;

      final doc = loadYaml(pubspec.readAsStringSync()) as YamlMap;
      final name = doc['name'] as String;

      allViolations.addAll(
        findViolations(
          packageName: name,
          dependencies: {...?_keysOf(doc['dependencies'])},
          devDependencies: {...?_keysOf(doc['dev_dependencies'])},
        ),
      );
      checked++;
    }
  }

  if (allViolations.isEmpty) {
    stdout.writeln('arch_check: $checked packages checked, no violations.');
    return;
  }

  stderr.writeln('arch_check: dependency direction violated.');
  for (final violation in allViolations) {
    stderr.writeln('  - $violation');
  }
  exit(1);
}

Iterable<String>? _keysOf(Object? node) {
  if (node is! YamlMap) return null;
  return node.keys.cast<String>();
}
