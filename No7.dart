import 'dart:io';

// Custom Exception Classes
class InvalidCredentialFormatException implements Exception {
  final String pesan;
  final String field;
  InvalidCredentialFormatException(this.pesan, this.field);
  
  @override
  String toString() => "InvalidCredentialFormatException: $pesan [$field]";
}

class LoginFailedException implements Exception {
  final String pesan;
  LoginFailedException(this.pesan);
  
  @override
  String toString() => "LoginFailedException: $pesan";
}

class EmptyCredentialException implements Exception {
  final String pesan;
  EmptyCredentialException(this.pesan);
  
  @override
  String toString() => "EmptyCredentialException: $pesan";
}

// Class User Database
class UserDatabase {
  // Database sederhana menggunakan Map
  final Map<String, String> users = {
    'admin123': 'pass123',
    'user1': 'mypassword',
    'pakgunar': 'secure2024',
    'john99': 'john456'
  };
  
  bool authenticate(String username, String password) {
    return users.containsKey(username) && users[username] == password;
  }
}

// Class Login System
class LoginSystem {
  final UserDatabase database = UserDatabase();
  int loginAttempts = 0;
  final int maxAttempts = 3;
  
  // Validasi format username dan password
  void validateFormat(String input, String fieldName) {
    if (input.isEmpty) {
      throw EmptyCredentialException("$fieldName tidak boleh kosong!");
    }
    
    // Cek apakah hanya berisi huruf dan angka (alphanumeric)
    RegExp alphanumeric = RegExp(r'^[a-zA-Z0-9]+$');
    
    if (!alphanumeric.hasMatch(input)) {
      throw InvalidCredentialFormatException(
        "$fieldName hanya boleh berisi huruf dan angka, tanpa spasi atau karakter khusus!",
        fieldName
      );
    }
    
    // Validasi panjang
    if (input.length < 4) {
      throw InvalidCredentialFormatException(
        "$fieldName minimal harus 4 karakter!",
        fieldName
      );
    }
  }
  
  bool login() {
    try {
      print("\n" + "=" * 50);
      print("           LOGIN SYSTEM");
      print("=" * 50);
      print("Ketentuan:");
      print("- Username dan password minimal 4 karakter");
      print("- Hanya boleh huruf dan angka (tanpa spasi/simbol)");
      print("- Maksimal ${maxAttempts} kali percobaan");
      print("=" * 50 + "\n");
      
      // Input Username
      stdout.write("Username: ");
      String? username = stdin.readLineSync();
      validateFormat(username ?? '', 'Username');
      
      // Input Password
      stdout.write("Password: ");
      String? password = stdin.readLineSync();
      validateFormat(password ?? '', 'Password');
      
      // Autentikasi
      loginAttempts++;
      
      if (!database.authenticate(username!, password!)) {
        throw LoginFailedException(
          "Login Failed, Username/Password Salah (Percobaan: $loginAttempts/$maxAttempts)"
        );
      }
      
      // Login berhasil
      print("\n" + "=" * 50);
      print("✅ LOGIN BERHASIL!");
      print("=" * 50);
      print("Selamat datang, $username!");
      print("Waktu login: ${DateTime.now()}");
      print("=" * 50);
      
      return true;
      
    } on EmptyCredentialException catch (e) {
      print("\n❌ ERROR: $e");
      return false;
      
    } on InvalidCredentialFormatException catch (e) {
      print("\n❌ ERROR: $e");
      return false;
      
    } on LoginFailedException catch (e) {
      print("\n❌ ERROR: $e");
      
      if (loginAttempts >= maxAttempts) {
        print("⚠️  Akun Anda telah diblokir karena terlalu banyak percobaan login gagal!");
      }
      return false;
      
    } catch (e) {
      print("\n❌ ERROR SISTEM: Terjadi kesalahan tidak terduga - $e");
      return false;
      
    } finally {
      print("\n✓ Proses autentikasi selesai.");
      print("=" * 50 + "\n");
    }
  }
  
  void startLoginProcess() {
    print("\n" + "▓" * 50);
    print("   SELAMAT DATANG DI APLIKASI SAMAR");
    print("▓" * 50);
    
    bool loggedIn = false;
    
    while (!loggedIn && loginAttempts < maxAttempts) {
      loggedIn = login();
      
      if (!loggedIn && loginAttempts < maxAttempts) {
        stdout.write("\nCoba login lagi? (y/n): ");
        String? response = stdin.readLineSync()?.toLowerCase();
        
        if (response != 'y') {
          print("\n👋 Terima kasih. Sampai jumpa!");
          break;
        }
      }
    }
    
    if (loginAttempts >= maxAttempts && !loggedIn) {
      print("\n🔒 SISTEM DIBLOKIR - Terlalu banyak percobaan login gagal!");
    }
    
    print("\n" + "▓" * 50);
    print("   PROGRAM SELESAI");
    print("▓" * 50 + "\n");
  }
}

void main() {
  // Menampilkan database user untuk testing
  print("\n📋 INFORMASI AKUN UNTUK TESTING:");
  print("=" * 50);
  print("Username     | Password");
  print("-" * 50);
  print("admin123     | pass123");
  print("user1        | mypassword");
  print("daniel     | secure2024");
  print("mar02       | mar1006");
  print("=" * 50);
  
  LoginSystem system = LoginSystem();
  system.startLoginProcess();
}