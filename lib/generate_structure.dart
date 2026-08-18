import 'dart:io';

void main() async {
  // قائمة المجلدات والملفات المراد إنشاؤها
  final List<String> paths = [
    'assets/',
    'lib/apps/core/extensions/',
    'lib/apps/core/network/',
    'lib/apps/core/router/',
    'lib/apps/core/utils/',
    'lib/apps/core/widgets/',
    'lib/apps/features/auth/data/models/',
    'lib/apps/features/auth/data/repo/',
    'lib/apps/features/auth/data/service/',
    'lib/apps/features/auth/presentation/controller/',
    'lib/apps/features/auth/presentation/screens/',
    'lib/apps/features/auth/presentation/widgets/',
    'lib/apps/main/',
    'lib/generated/app_colors.dart',
    'lib/generated/image_assets.dart',
    'lib/generated/style_atom.dart',
    'lib/main.dart',
  ];

  for (String path in paths) {
    if (path.endsWith('/')) {
      // إنشاء مجلد
      final directory = Directory(path);
      if (!await directory.exists()) {
        await directory.create(recursive: true);
        print('Directory created: $path');
      }
    } else {
      // إنشاء ملف (ومجلده الأب إذا لم يكن موجوداً)
      final file = File(path);
      if (!await file.exists()) {
        await file.create(recursive: true);
        print('File created: $path');
      }
    }
  }

  print('\n Done generating project structure!');
}