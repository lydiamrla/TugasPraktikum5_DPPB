import 'dart:io';

// Custom Exception Classes
class EmptyInputException implements Exception {
  final String pesan;
  EmptyInputException(this.pesan);
  
  @override
  String toString() => "EmptyInputException: $pesan";
}

class InvalidYearException implements Exception {
  final String pesan;
  final String input;
  InvalidYearException(this.pesan, this.input);
  
  @override
  String toString() => "InvalidYearException: $pesan (Input: '$input')";
}

class InvalidDurationException implements Exception {
  final String pesan;
  final String input;
  InvalidDurationException(this.pesan, this.input);
  
  @override
  String toString() => "InvalidDurationException: $pesan (Input: '$input')";
}

// Class Film
class Film {
  String judul;
  int tahunRilis;
  int durasi;
  
  Film(this.judul, this.tahunRilis, this.durasi);
  
  void tampilkanInfo() {
    print("\n===== INFORMASI FILM =====");
    print("Judul        : $judul");
    print("Tahun Rilis  : $tahunRilis");
    print("Durasi       : $durasi menit");
    print("==========================");
  }
}

// Class untuk Pengelolaan Film
class FilmManager {
  Film? inputDataFilm() {
    String? judul;
    int? tahunRilis;
    int? durasi;
    
    try {
      // Input Judul Film
      stdout.write("Masukkan judul film: ");
      judul = stdin.readLineSync();
      
      if (judul == null || judul.trim().isEmpty) {
        throw EmptyInputException("Judul film tidak boleh kosong!");
      }
      
      // Input Tahun Rilis
      stdout.write("Masukkan tahun rilis: ");
      String? inputTahun = stdin.readLineSync();
      
      if (inputTahun == null || inputTahun.trim().isEmpty) {
        throw EmptyInputException("Tahun rilis tidak boleh kosong!");
      }
      
      tahunRilis = int.tryParse(inputTahun);
      
      if (tahunRilis == null) {
        throw InvalidYearException("Tahun rilis harus berupa angka!", inputTahun);
      }
      
      if (tahunRilis < 1888 || tahunRilis > DateTime.now().year) {
        throw InvalidYearException(
          "Tahun rilis tidak valid! Harus antara 1888 - ${DateTime.now().year}", 
          inputTahun
        );
      }
      
      // Input Durasi
      stdout.write("Masukkan durasi film (menit): ");
      String? inputDurasi = stdin.readLineSync();
      
      if (inputDurasi == null || inputDurasi.trim().isEmpty) {
        throw EmptyInputException("Durasi film tidak boleh kosong!");
      }
      
      durasi = int.tryParse(inputDurasi);
      
      if (durasi == null) {
        throw InvalidDurationException("Durasi harus berupa angka!", inputDurasi);
      }
      
      if (durasi <= 0) {
        throw InvalidDurationException("Durasi harus lebih dari 0 menit!", inputDurasi);
      }
      
      // Jika semua validasi berhasil, buat object Film
      return Film(judul, tahunRilis, durasi);
      
    } on EmptyInputException catch (e, s) {
      print("\n❌ ERROR: $e");
      print("Stack Trace: ${s.toString().split('\n').take(2).join('\n')}");
      return null;
      
    } on InvalidYearException catch (e, s) {
      print("\n❌ ERROR: $e");
      print("Stack Trace: ${s.toString().split('\n').take(2).join('\n')}");
      return null;
      
    } on InvalidDurationException catch (e, s) {
      print("\n❌ ERROR: $e");
      print("Stack Trace: ${s.toString().split('\n').take(2).join('\n')}");
      return null;
      
    } catch (e, s) {
      print("\n❌ ERROR TIDAK TERDUGA: $e");
      print("Stack Trace: ${s.toString().split('\n').take(2).join('\n')}");
      return null;
      
    } finally {
      print("\n✓ Proses input data film telah selesai dijalankan.");
      print("=" * 50);
    }
  }
}

void main() {
  print("\n" + "=" * 50);
  print("   PROGRAM PENGELOLAAN DATA FILM");
  print("=" * 50 + "\n");
  
  FilmManager manager = FilmManager();
  Film? film = manager.inputDataFilm();
  
  if (film != null) {
    print("\nData film berhasil disimpan!");
    film.tampilkanInfo();
  } else {
    print("\n Data film gagal disimpan karena terjadi kesalahan input.");
  }
  
  print("\n" + "=" * 50);
  print("   PROGRAM SELESAI");
  print("=" * 50);
}