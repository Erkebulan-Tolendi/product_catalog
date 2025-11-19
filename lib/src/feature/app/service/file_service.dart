// import 'dart:io';

// import 'package:device_info_plus/device_info_plus.dart';
// import 'package:file_picker/file_picker.dart';
// import 'package:product_catalog/src/core/utils/talker_logger_util.dart';
// // ignore: depend_on_referenced_packages
// import 'package:mime/mime.dart';
// import 'package:path/path.dart' as path;
// import 'package:permission_handler/permission_handler.dart';

// /// Результат валидации файла
// class FileValidationResult {
//   final bool isValid;
//   final String? error;
//   final File? file;
//   final FileInfo? fileInfo;

//   FileValidationResult({required this.isValid, this.error, this.file, this.fileInfo});
// }

// /// Информация о файле резюме
// class FileInfo {
//   final String name;
//   final String path;
//   final int size;
//   final String sizeFormatted;
//   final String extension;
//   final String? mimeType;
//   final DateTime modified;

//   FileInfo({
//     required this.name,
//     required this.path,
//     required this.size,
//     required this.sizeFormatted,
//     required this.extension,
//     this.mimeType,
//     required this.modified,
//   });
// }

// class FileService {
//   static final FileService _instance = FileService._internal();
//   factory FileService() => _instance;
//   FileService._internal();

//   // Максимальный размер файла в байтах (10 МБ)
//   static const int maxFileSize = 10 * 1024 * 1024;

//   // Допустимые расширения файлов
//   static const List<String> allowedExtensions = ['pdf', 'doc', 'docx'];

//   // Допустимые MIME типы
//   static const List<String> allowedMimeTypes = [
//     'application/pdf',
//     'application/msword',
//     'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
//   ];

//   /// Запрос разрешений для работы с файлами
//   Future<bool> requestStoragePermissions() async {
//     try {
//       if (Platform.isAndroid) {
//         final androidInfo = await DeviceInfoPlugin().androidInfo;
//         final sdkInt = androidInfo.version.sdkInt;

//         if (sdkInt >= 33) {
//           // Android 13+ - запрашиваем разрешения для медиа
//           final permissions = await [
//             Permission.photos,
//             Permission.videos,
//             Permission.audio,
//           ].request();

//           return permissions.values.any(
//             (status) => status == PermissionStatus.granted || status == PermissionStatus.limited,
//           );
//         } else if (sdkInt >= 30) {
//           // Android 11-12
//           final manageExternalStorage = await Permission.manageExternalStorage.request();
//           if (manageExternalStorage == PermissionStatus.granted) {
//             return true;
//           }

//           final storagePermission = await Permission.storage.request();
//           return storagePermission == PermissionStatus.granted;
//         } else {
//           // Android 10 и ниже
//           final storagePermission = await Permission.storage.request();
//           return storagePermission == PermissionStatus.granted;
//         }
//       }

//       return true;
//     } catch (e) {
//       TalkerLoggerUtil.talker.error('Ошибка при запросе разрешений: $e');
//       return false;
//     }
//   }

//   /// Проверка текущих разрешений
//   Future<bool> checkStoragePermissions() async {
//     try {
//       if (Platform.isAndroid) {
//         final androidInfo = await DeviceInfoPlugin().androidInfo;
//         final sdkInt = androidInfo.version.sdkInt;

//         if (sdkInt >= 33) {
//           // Android 13+
//           final photosStatus = await Permission.photos.status;
//           final videosStatus = await Permission.videos.status;
//           final audioStatus = await Permission.audio.status;

//           return photosStatus.isGranted || videosStatus.isGranted || audioStatus.isGranted;
//         } else if (sdkInt >= 30) {
//           // Android 11-12
//           final manageExternalStorage = await Permission.manageExternalStorage.status;
//           if (manageExternalStorage.isGranted) {
//             return true;
//           }

//           final storageStatus = await Permission.storage.status;
//           return storageStatus.isGranted;
//         } else {
//           // Android 10 и ниже
//           final storageStatus = await Permission.storage.status;
//           return storageStatus.isGranted;
//         }
//       }

//       return true;
//     } catch (e) {
//       TalkerLoggerUtil.talker.error('Ошибка при проверке разрешений: $e');
//       return false;
//     }
//   }

//   /// Валидация файла резюме
//   Future<FileValidationResult> _validateResumeFile(File file) async {
//     try {
//       // Проверка существования файла
//       if (!await file.exists()) {
//         return FileValidationResult(isValid: false, error: 'Файл не найден');
//       }

//       // Получение информации о файле
//       final stat = await file.stat();
//       final size = stat.size;
//       final fileName = path.basename(file.path);
//       final extension = path.extension(fileName).toLowerCase().replaceAll('.', '');

//       // Проверка размера файла
//       if (size > maxFileSize) {
//         return FileValidationResult(isValid: false, error: 'Размер файла превышает 10 МБ');
//       }

//       // Проверка расширения файла
//       if (!allowedExtensions.contains(extension)) {
//         return FileValidationResult(
//           isValid: false,
//           error:
//               'Неподдерживаемый формат файла. Допустимые форматы: ${allowedExtensions.join(', ').toUpperCase()}',
//         );
//       }

//       // Проверка MIME типа
//       final mimeType = lookupMimeType(file.path);
//       if (mimeType == null || !allowedMimeTypes.contains(mimeType)) {
//         return FileValidationResult(
//           isValid: false,
//           error: 'Неверный тип файла. Файл должен быть PDF, DOC или DOCX',
//         );
//       }

//       // Создание информации о файле
//       final fileInfo = FileInfo(
//         name: fileName,
//         path: file.path,
//         size: size,
//         sizeFormatted: _formatFileSize(size),
//         extension: extension,
//         mimeType: mimeType,
//         modified: stat.modified,
//       );

//       return FileValidationResult(isValid: true, file: file, fileInfo: fileInfo);
//     } catch (e) {
//       return FileValidationResult(isValid: false, error: 'Ошибка при валидации файла: $e');
//     }
//   }

//   /// Выбор файла резюме
//   Future<FileValidationResult> pickResumeFile() async {
//     try {
//       // Проверяем и запрашиваем разрешения
//       final hasPermission = await checkStoragePermissions();
//       if (!hasPermission) {
//         final granted = await requestStoragePermissions();
//         if (!granted) {
//           return FileValidationResult(isValid: false, error: 'Нет разрешений для доступа к файлам');
//         }
//       }

//       // Выбираем файл
//       final result = await FilePicker.platform.pickFiles(
//         type: FileType.custom,
//         allowedExtensions: allowedExtensions,
//       );

//       if (result == null || result.files.isEmpty) {
//         return FileValidationResult(isValid: false, error: 'Файл не выбран');
//       }

//       final platformFile = result.files.first;
//       if (platformFile.path == null) {
//         return FileValidationResult(isValid: false, error: 'Не удалось получить путь к файлу');
//       }

//       final file = File(platformFile.path!);

//       // Валидируем файл
//       return await _validateResumeFile(file);
//     } catch (e) {
//       return FileValidationResult(isValid: false, error: 'Ошибка при выборе файла: $e');
//     }
//   }

//   /// Форматирование размера файла
//   String _formatFileSize(int bytes) {
//     if (bytes < 1024) return '$bytes Б';
//     if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} КБ';
//     if (bytes < 1024 * 1024 * 1024) return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} МБ';
//     return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} ГБ';
//   }

//   /// Получение форматированной строки с требованиями
//   String getRequirementsText() {
//     final formats = allowedExtensions.map((ext) => ext.toUpperCase()).join(', ');
//     return 'Допустимый формат: $formats ∙ до ${_formatFileSize(maxFileSize)}';
//   }
// }
