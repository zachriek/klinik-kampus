// main.dart
//
// Aplikasi WebView Flutter yang menampilkan situs https://klinik-fe-blush.vercel.app
//
// Fitur:
// - AppBar dengan judul aplikasi
// - Linear progress indicator (loading bar) di bawah AppBar saat halaman dimuat
// - Navigasi dasar: Kembali, Maju, dan Muat Ulang
// - Tombol Kembali/Maju otomatis dinonaktifkan jika tidak ada riwayat
// - JavaScript diaktifkan
//
// Plugin yang digunakan: webview_flutter (versi terbaru, ^4.x)

import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() {
  // Memastikan binding Flutter siap sebelum menjalankan aplikasi.
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

/// Widget root aplikasi.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Klinik WebView',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.teal,
        useMaterial3: true,
      ),
      home: const WebViewPage(),
    );
  }
}

/// Halaman utama yang berisi WebView.
class WebViewPage extends StatefulWidget {
  const WebViewPage({super.key});

  @override
  State<WebViewPage> createState() => _WebViewPageState();
}

class _WebViewPageState extends State<WebViewPage> {
  // URL situs web yang akan ditampilkan.
  static const String _initialUrl = 'https://klinik-fe-blush.vercel.app';

  // Controller utama untuk mengendalikan WebView (navigasi, reload, dll).
  late final WebViewController _controller;

  // Menyimpan persentase kemajuan pemuatan halaman (0 - 100).
  int _loadingProgress = 0;

  // Menandai apakah halaman sedang dimuat. Digunakan untuk menampilkan/menyembunyikan progress bar.
  bool _isLoading = true;

  // Status apakah ada riwayat untuk Kembali / Maju.
  // Digunakan untuk mengaktifkan/menonaktifkan tombol navigasi.
  bool _canGoBack = false;
  bool _canGoForward = false;

  @override
  void initState() {
    super.initState();
    _initWebViewController();
  }

  /// Inisialisasi WebViewController beserta pengaturan dan callback-nya.
  void _initWebViewController() {
    _controller = WebViewController()
      // Mengaktifkan JavaScript tanpa batasan agar situs berfungsi penuh.
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      // Warna latar belakang saat halaman belum sepenuhnya termuat.
      ..setBackgroundColor(Colors.white)
      // Mendaftarkan callback untuk berbagai peristiwa navigasi.
      ..setNavigationDelegate(
        NavigationDelegate(
          // Dipanggil berulang kali selama proses pemuatan halaman.
          onProgress: (int progress) {
            setState(() {
              _loadingProgress = progress;
            });
          },
          // Dipanggil saat halaman mulai dimuat.
          onPageStarted: (String url) {
            setState(() {
              _isLoading = true;
            });
          },
          // Dipanggil saat halaman selesai dimuat.
          onPageFinished: (String url) async {
            // Perbarui status tombol navigasi setelah halaman selesai dimuat.
            await _updateNavigationButtons();
            setState(() {
              _isLoading = false;
            });
          },
          // Dipanggil jika terjadi error saat memuat resource.
          onWebResourceError: (WebResourceError error) {
            debugPrint('Error memuat halaman: ${error.description}');
          },
        ),
      )
      // Memuat URL awal.
      ..loadRequest(Uri.parse(_initialUrl));
  }

  /// Memperbarui status apakah tombol Kembali / Maju dapat digunakan,
  /// berdasarkan riwayat navigasi WebView saat ini.
  Future<void> _updateNavigationButtons() async {
    final bool canGoBack = await _controller.canGoBack();
    final bool canGoForward = await _controller.canGoForward();
    setState(() {
      _canGoBack = canGoBack;
      _canGoForward = canGoForward;
    });
  }

  /// Aksi tombol Kembali: navigasi ke halaman sebelumnya jika memungkinkan.
  Future<void> _goBack() async {
    if (await _controller.canGoBack()) {
      await _controller.goBack();
      await _updateNavigationButtons();
    }
  }

  /// Aksi tombol Maju: navigasi ke halaman berikutnya jika memungkinkan.
  Future<void> _goForward() async {
    if (await _controller.canGoForward()) {
      await _controller.goForward();
      await _updateNavigationButtons();
    }
  }

  /// Aksi tombol Muat Ulang: memuat ulang halaman saat ini.
  Future<void> _reload() async {
    await _controller.reload();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Klinik WebView'),
        // PreferredSize digunakan agar progress bar menempel tepat di bawah AppBar.
        bottom: _isLoading
            ? PreferredSize(
                preferredSize: const Size.fromHeight(4.0),
                child: LinearProgressIndicator(
                  // Nilai 0.0 - 1.0 menunjukkan persentase kemajuan pemuatan.
                  value: _loadingProgress / 100.0,
                  minHeight: 4.0,
                  backgroundColor: Colors.teal.shade100,
                ),
              )
            : null,
      ),
      // WebViewWidget menampilkan konten web yang dikendalikan oleh _controller.
      body: WebViewWidget(controller: _controller),
      // BottomNavigationBar berisi tombol navigasi dasar.
      bottomNavigationBar: BottomAppBar(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Tombol Kembali: dinonaktifkan (greyed out) jika tidak ada riwayat mundur.
            IconButton(
              icon: const Icon(Icons.arrow_back),
              tooltip: 'Kembali',
              onPressed: _canGoBack ? _goBack : null,
            ),
            // Tombol Maju: dinonaktifkan jika tidak ada riwayat maju.
            IconButton(
              icon: const Icon(Icons.arrow_forward),
              tooltip: 'Maju',
              onPressed: _canGoForward ? _goForward : null,
            ),
            // Tombol Muat Ulang: selalu aktif.
            IconButton(
              icon: const Icon(Icons.refresh),
              tooltip: 'Muat Ulang',
              onPressed: _reload,
            ),
          ],
        ),
      ),
    );
  }
}
