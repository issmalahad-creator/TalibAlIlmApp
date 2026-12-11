import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

/// Points `sqflite` at SQLite-over-FFI on Windows/Linux, where the
/// `sqflite` plugin has no native side (docs/WINDOWS_DESKTOP_PLAN.md, D0).
///
/// Call once in `main()` before anything opens a database. The ~50
/// repositories keep calling `openDatabase`/`getDatabasesPath` unchanged:
/// they go through the global `databaseFactory`, which this replaces.
/// On Android/iOS/macOS it does nothing. The SQLite library itself comes
/// from the `sqlite3` package's build hook (FTS5 included), so no DLL is
/// shipped by hand.
///
/// The databases live in the per-user app-support folder (on Windows
/// `%APPDATA%\<company>\<app>\databases`). Without this, the FFI factory
/// would put them under the current working directory.
Future<void> initDesktopDatabase() async {
  if (kIsWeb) return;
  if (!(Platform.isWindows || Platform.isLinux)) return;
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;
  final support = await getApplicationSupportDirectory();
  await databaseFactory.setDatabasesPath(p.join(support.path, 'databases'));
}
