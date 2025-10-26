void main() {
  print("\n******** MENGGUNAKAN MULTIPLE CATCH (ArgumentError) ********\n");
  try {
    List<int> array = List.filled(-5, 0); // ukuran negatif → ArgumentError
    print("Elemen array: $array");
    print("Pernyataan dalam blok try setelah bebas dari exception.");
  } on RangeError catch (e) {
    print(
      "RangeError: Anda mengakses array di luar indeks yang dideklarasikan.",
    );
    print("Detail error: $e");
  } on ArgumentError catch (e) {
    print("ArgumentError: Anda membuat array dengan ukuran yang salah.");
    print("Detail error: $e");
  } catch (e) {
    print("Exception umum: ${e.runtimeType} → $e");
  }
  print("\nPernyataan di luar blok try-catch.");
}
