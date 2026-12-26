import 'package:android_file_picker/src/android_platform_file.dart';
import 'package:cross_file/cross_file.dart';
import 'package:cross_file_android/cross_file_android.dart';
import 'package:cross_file_platform_interface/cross_file_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUpAll(() => CrossFilePlatform.instance = CrossFileAndroid());

  test('reads an uncopied document through its content URI', () {
    const uri = 'content://com.example.documents/document/1';
    final file = AndroidPlatformFile.fromMap({'path': uri, 'name': 'a.txt'});

    expect(file.path, isNull);
    expect(file.xFile, isA<ScopedStorageXFile>());
    expect(file.xFile.uri, uri);
  });
}
