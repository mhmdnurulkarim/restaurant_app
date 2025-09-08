import 'dart:async';
import 'dart:io';

String toFriendlyMessage(Object error) {
  if (error is TimeoutException) return 'Koneksi lambat. Coba lagi sebentar.';
  if (error is SocketException) {
    return 'Tidak ada internet. Periksa koneksi Anda.';
  }
  if (error.toString().contains('401')) {
    return 'Sesi berakhir. Silakan login lagi.';
  }
  if (error.toString().contains('404')) return 'Data tidak ditemukan.';
  if (error.toString().contains('503')) return 'Server sibuk. Coba lagi nanti.';
  return 'Terjadi kendala. Coba lagi ya.';
}
