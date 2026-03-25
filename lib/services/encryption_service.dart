import 'package:encrypt/encrypt.dart' as encrypt_lib;

class EncryptionService {
  static final encrypt_lib.Key _key = encrypt_lib.Key.fromUtf8('my32lengthsupersecretnooneknows1');
  static final encrypt_lib.IV _iv = encrypt_lib.IV.fromLength(16);

  String encryptText(String plainText) {
    final encrypter = encrypt_lib.Encrypter(encrypt_lib.AES(_key));
    final encrypted = encrypter.encrypt(plainText, iv: _iv);
    return encrypted.base64;
  }

  String decrypt(String cipherText) {
    final encrypter = encrypt_lib.Encrypter(encrypt_lib.AES(_key));
    final decrypted = encrypter.decrypt64(cipherText, iv: _iv);
    return decrypted;
  }

  String encrypt(String plainText) => encryptText(plainText);
}
