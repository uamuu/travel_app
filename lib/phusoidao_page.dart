import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; // Import ฟอนต์

class PhuSoiDaoPage extends StatelessWidget {
  const PhuSoiDaoPage({super.key});

  @override
  Widget build(BuildContext context) {
    // รูปปกที่เราจะใช้เชื่อม Hero Animation
    const String heroImage = "assets/phu_cover.jpg";

    return Theme(
       data: ThemeData(
        textTheme: GoogleFonts.kanitTextTheme(Theme.of(context).textTheme),
      ),
      child: Scaffold(
        extendBodyBehindAppBar: true,
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          // ปุ่มย้อนกลับแบบกระจกฝ้า (Frosted Glass effect)
          leading: Container(
            margin: const EdgeInsets.only(left: 12, top: 8),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.2),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withOpacity(0.3), width: 1)
            ),
            child: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          actions: [
            // ปุ่ม Favorite เพิ่มความสมจริง
            Container(
              margin: const EdgeInsets.only(right: 16, top: 8),
               decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.2),
                shape: BoxShape.circle,
                 border: Border.all(color: Colors.white.withOpacity(0.3), width: 1)
              ),
              child: IconButton(
                icon: const Icon(Icons.favorite_border, color: Colors.white),
                onPressed: () {},
              ),
            )
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              // 1. ส่วนภาพปก + Hero
              Stack(
                children: [
                  // 🔥 HERO WIDGET: รับช่วงต่อจากหน้า Home 🔥
                  Hero(
                    tag: heroImage, // tag ต้องตรงกับหน้า Home เป๊ะๆ
                    child: Container(
                      height: 450, // สูงขึ้นอีกนิด
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(heroImage),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  // Gradient Overlay ที่เข้มขึ้นด้านล่าง
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.black.withOpacity(0.2), Colors.transparent, Colors.black.withOpacity(0.8)],
                          stops: const [0.0, 0.5, 1.0]
                        ),
                      ),
                    ),
                  ),
                  // ชื่อสถานที่บนรูป (ย้ายมาอยู่ตรงนี้ให้ดูอลังการ)
                  Positioned(
                    bottom: 50,
                    left: 24,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                         Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.orange,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text("Popular Choice", style: GoogleFonts.kanit(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(height: 10),
                        Text("ภูสอยดาว 🌲", style: GoogleFonts.kanit(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold, height: 1)),
                         const SizedBox(height: 10),
                        Row(
                        children: [
                          const Icon(Icons.location_on, color: Colors.white70, size: 18),
                          const SizedBox(width: 5),
                          Text("อุตรดิตถ์, Thailand", style: GoogleFonts.kanit(color: Colors.white70, fontSize: 16)),
                        ],
                      ),
                      ],
                    ),
                  ),
                ],
              ),
      
              // 2. ส่วนเนื้อหา (Content)
              Container(
                transform: Matrix4.translationValues(0, -30, 0), // ดันขึ้นไปทับรูปนิดเดียวพอ
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 35),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ข้อมูลสรุป (Overview)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildInfoChip(Icons.star_rounded, Colors.orange, "4.9 (2.5k รีวิว)"),
                        _buildInfoChip(Icons.terrain_rounded, Colors.green, "2,102 ม."),
                        _buildInfoChip(Icons.timer_outlined, Colors.blue, "เดิน 4-6 ชม."),
                      ],
                    ),
                    const SizedBox(height: 35),
      
                    Text("ไฮไลท์สำคัญ ✨", style: GoogleFonts.kanit(fontSize: 22, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 15),
                    Text(
                      "   ที่สุดของความโรแมนติกในหน้าฝน ต้องยกให้ที่นี่! กับการเดินเท้า 6.5 กิโลเมตรเพื่อพิชิต 'ลานสนสามใบ' ที่ใหญ่ที่สุดในไทย\n\n"
                      "   ช่วงเดือน ส.ค. - ต.ค. จะพบกับ 'ดอกหงอนนาค' สีม่วงบานสะพรั่งเต็มทุ่ง ตัดกับสายหมอกสีขาวที่ลอยผ่านตลอดเวลา บรรยากาศเหมือนอยู่ต่างประเทศ",
                      style: GoogleFonts.kanit(fontSize: 16, height: 1.8, color: Colors.grey[700]),
                    ),
      
                    const SizedBox(height: 35),
      
                    // Gallery
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("บรรยากาศ", style: GoogleFonts.kanit(fontSize: 22, fontWeight: FontWeight.bold)),
                        Text("ดูทั้งหมด", style: GoogleFonts.kanit(color: Colors.blueAccent)),
                      ],
                    ),
                    const SizedBox(height: 15),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      // เพิ่ม padding ให้เงาไม่ขาด
                      padding: const EdgeInsets.only(bottom: 15),
                      child: Row(
                        children: [
                          _buildGalleryItem("assets/phu_flower.jpg"),
                          _buildGalleryItem("assets/phu_camp.jpg"),
                          _buildGalleryItem("assets/phu_cover.jpg"),
                        ],
                      ),
                    ),
      
                    const SizedBox(height: 100), // เว้นที่ให้ปุ่มด้านล่าง
                  ],
                ),
              ),
            ],
          ),
        ),
        // ปุ่มจองแบบลอยตัว (Floating Bottom Button)
        bottomNavigationBar: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20, offset: const Offset(0,-5))]
          ),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E7D32), // สีเขียวเข้มแบบผู้ดี
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 18),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              elevation: 8,
              shadowColor: Colors.green.withOpacity(0.5),
            ),
            onPressed: () {},
            child: Text("วางแผนการเดินทาง | ฿1,500~", style: GoogleFonts.kanit(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
        ),
      ),
    );
  }

  // Widget สร้างชิปข้อมูลเล็กๆ
  Widget _buildInfoChip(IconData icon, Color color, String text) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 8),
        Text(text, style: GoogleFonts.kanit(fontWeight: FontWeight.w500, color: Colors.grey[800])),
      ],
    );
  }

  Widget _buildGalleryItem(String imagePath) {
    return Container(
      margin: const EdgeInsets.only(right: 15),
      width: 180,
      height: 130,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.blueGrey.withOpacity(0.2),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover,
        ),
      ),
       child: ClipRRect(
         borderRadius: BorderRadius.circular(25),
         child: Container(
           decoration: BoxDecoration(
             gradient: LinearGradient(
               begin: Alignment.topCenter,
               end: Alignment.bottomCenter,
               colors: [Colors.transparent, Colors.black.withOpacity(0.3)]
             )
           ),
         ),
       ),
    );
  }
}