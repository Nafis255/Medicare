import 'package:flutter/material.dart';
import '../core/theme_app.dart';

class BaseScaffold extends StatelessWidget {
  final Widget body;
  final PreferredSizeWidget? appBar;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;
  final Color? backgroundColor;

  const BaseScaffold({
    super.key,
    required this.body,
    this.appBar,
    this.floatingActionButton,
    this.bottomNavigationBar,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Warna dasar putih kebiruan yang sangat terang
      backgroundColor: backgroundColor ?? const Color(0xFFF8FAFC), 
      appBar: appBar,
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: bottomNavigationBar,
      body: Stack(
        children: [
          // --- LAYER 1: BACKGROUND TEXTURE (GELOMBANG) ---
          Positioned.fill(
            child: CustomPaint(
              // Menggunakan Painter Gelombang Khusus
              painter: WavePatternPainter(
                // Warna Biru Utama, tapi SANGAT transparan (5%)
                color: AppTheme.primaryColor.withOpacity(0.15),
              ),
            ),
          ),

          // --- LAYER 2: KONTEN HALAMAN ---
          // Ditaruh di atas tekstur
          SafeArea(
            top: false, // Set false agar header gradient bisa tembus ke atas status bar
            child: body,
          ),
        ],
      ),
    );
  }
}

/// Painter khusus untuk menggambar pola gelombang halus
class WavePatternPainter extends CustomPainter {
  final Color color;
  WavePatternPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke // Hanya garis, bukan isian
      ..strokeWidth = 3.0 // Garis tipis
      ..strokeCap = StrokeCap.round;

    final path = Path();
    
    // Jarak vertikal antar gelombang
    const double spacing = 100.0; 
    // Tinggi/Amplitudo gelombang
    const double waveHeight = 50.0; 

    // Loop untuk menggambar gelombang dari atas ke bawah layar
    for (double i = 0; i < size.height + spacing; i += spacing) {
      // Mulai jalur dari kiri
      path.moveTo(0, i);
      
      // Buat kurva bezier (gelombang)
      // Titik kontrol 1 (Puncak atas)
      path.quadraticBezierTo(
        size.width * 0.25, // X: seperempat layar
        i - waveHeight,    // Y: naik
        size.width * 0.5,  // X: tengah layar (titik tujuan 1)
        i                  // Y: kembali ke tengah
      );
      // Titik kontrol 2 (Lembah bawah)
      path.quadraticBezierTo(
        size.width * 0.75, // X: tiga perempat layar
        i + waveHeight,    // Y: turun
        size.width,        // X: ujung kanan layar (titik tujuan akhir)
        i                  // Y: kembali ke tengah
      );
    }
    
    // Gambar jalur tersebut ke kanvas
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    // Tidak perlu repaint ulang karena polanya statis
    return false;
  }
}