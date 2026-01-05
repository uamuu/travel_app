import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; // Import ฟอนต์
import 'phusoidao_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // ใช้ Theme คุมฟอนต์ทั้งหน้า
    return Theme(
      data: ThemeData(
        textTheme: GoogleFonts.kanitTextTheme(Theme.of(context).textTheme), // ใช้ฟอนต์ Kanit
      ),
      child: Scaffold(
        backgroundColor: Colors.grey[50], // พื้นหลังขาวอมเทานิดๆ ดูสบายตา
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeroSection(),
              const SizedBox(height: 35),
              
              // ส่วนยอดนิยม
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("ยอดนิยม 🔥", style: GoogleFonts.kanit(fontSize: 24, fontWeight: FontWeight.w600)),
                        Text("ดูทั้งหมด", style: GoogleFonts.kanit(color: Colors.blueAccent, fontWeight: FontWeight.w500)),
                      ],
                    ),
                    const SizedBox(height: 20),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      // เพิ่ม padding รอบๆ เพื่อให้เงาไม่โดนตัด
                      padding: const EdgeInsets.only(bottom: 20),
                      child: Row(
                        children: [
                          // --- การ์ดภูสอยดาว ---
                          _buildDestinationCard(
                            context,
                            name: "ภูสอยดาว",
                            location: "อุตรดิตถ์",
                            rating: 4.9,
                            imagePath: "assets/phu_cover.jpg",
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const PhuSoiDaoPage()),
                              );
                            },
                          ),
                          
                          const SizedBox(width: 20),

                          // --- การ์ดเกาะล้าน (แก้ให้แล้วครับ) ---
                          _buildDestinationCard(
                            context,
                            name: "เกาะล้าน",
                            location: "ชลบุรี",
                            rating: 4.5,
                            imagePath: "assets/koh_larn.jpg", // ✅ แก้เป็นชื่อรูปใหม่แล้ว (อย่าลืมเอารูปใส่ folder assets นะครับ)
                            onTap: () {
                              // ใส่โค้ดเปลี่ยนหน้าตรงนี้ในอนาคต
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeroSection() {
    return Stack(
      children: [
        // รูปภาพพร้อมมุมโค้งด้านล่าง
        ClipRRect(
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(40),
            bottomRight: Radius.circular(40),
          ),
          child: Image.asset(
            "assets/phu_cover.jpg",
            height: 400,
            width: double.infinity,
            fit: BoxFit.cover,
            alignment: Alignment.topCenter, // จัดรูปให้เห็นส่วนบนสวยๆ
          ),
        ),
        // Gradient Overlay ที่นุ่มนวลขึ้น
        Container(
          height: 400,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(40), bottomRight: Radius.circular(40)),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withOpacity(0.3), // ข้างบนมืดนิดหน่อยให้อ่าน Text ง่าย
                Colors.transparent,
                Colors.black.withOpacity(0.8), // ข้างล่างเข้มเน้นๆ
              ],
            ),
          ),
        ),
        // ข้อความ
        Positioned(
          bottom: 50,
          left: 24,
          right: 24,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               Text(
                "ค้นพบ...",
                style: GoogleFonts.kanit(color: Colors.white70, fontSize: 20, fontWeight: FontWeight.w300),
              ),
              Text(
                "ที่เที่ยวในฝันของคุณ",
                style: GoogleFonts.kanit(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold, height: 1.2),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDestinationCard(
    BuildContext context, {
    required String name,
    required String location,
    required double rating,
    required String imagePath,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 240,
        height: 320,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          // เงาที่นุ่มนวลและฟุ้งกระจาย
          boxShadow: [
            BoxShadow(
              color: Colors.blueGrey.withOpacity(0.2),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        // ใช้ ClipRRect เพื่อตัดขอบรูปและ Gradient ให้โค้งตาม Container
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: Stack(
            children: [
              // 🔥 HERO WIDGET: กุญแจสำคัญของอนิเมชั่น 🔥
              Hero(
                tag: imagePath, // tag ต้องตรงกับหน้าปลายทาง
                child: Image.asset(
                  imagePath, 
                  height: 320, 
                  width: double.infinity, 
                  fit: BoxFit.cover,
                  // เพิ่มตัวกัน Error เผื่อหารูปไม่เจอ
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[300],
                      child: const Center(child: Text("ไม่พบรูปภาพ", style: TextStyle(color: Colors.grey))),
                    );
                  },
                ),
              ),
              // Gradient Overlay
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black.withOpacity(0.9)],
                    stops: const [0.4, 1.0],
                  ),
                ),
              ),
              // เนื้อหา
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: GoogleFonts.kanit(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined, color: Colors.white70, size: 18),
                        const SizedBox(width: 5),
                        Text(location, style: GoogleFonts.kanit(color: Colors.white70, fontSize: 16)),
                        const Spacer(),
                         Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2), // พื้นหลังใสๆ แบบกระจก
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.star_rounded, color: Colors.amber, size: 18),
                              const SizedBox(width: 4),
                              Text(rating.toString(), style: GoogleFonts.kanit(color: Colors.white, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}