import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // ตัวแปรเก็บสถานะ Dark Mode (เริ่มต้นเป็น Light Mode)
  bool isDarkMode = false;

  // ฟังก์ชันสลับโหมด
  void toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // Theme สำหรับ Light Mode
      theme: ThemeData(
        fontFamily: 'Prompt',
        scaffoldBackgroundColor: const Color(0xFFF5F5F7),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2D3142),
          brightness: Brightness.light,
        ),
      ),
      // Theme สำหรับ Dark Mode
      darkTheme: ThemeData(
        fontFamily: 'Prompt',
        scaffoldBackgroundColor: const Color(0xFF121212),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2D3142),
          brightness: Brightness.dark,
        ),
      ),
      // เลือก Theme ตามสถานะ isDarkMode
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      initialRoute: '/',
      routes: {
        '/': (context) => MyHomePage(onToggleTheme: toggleTheme, isDarkMode: isDarkMode),
        '/second': (context) => SecondPage(onToggleTheme: toggleTheme, isDarkMode: isDarkMode),
      },
    );
  }
}

// ==================== หน้าแรก: ข้อมูลส่วนตัว ====================
class MyHomePage extends StatelessWidget {
  final VoidCallback onToggleTheme; // Callback สำหรับสลับโหมด
  final bool isDarkMode; // สถานะ Dark Mode

  const MyHomePage({super.key, required this.onToggleTheme, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const ClampingScrollPhysics(), // ปิดเอฟเฟกต์เด้ง
          child: Column(
            children: [
              // Header พร้อมรูปโปรไฟล์
              _buildHeader(context),
              const SizedBox(height: 30),
              // รายละเอียดข้อมูล
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("รายละเอียด", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Theme.of(context).colorScheme.onSurface)),
                        // ปุ่มสลับ Dark Mode
                        IconButton(
                          onPressed: onToggleTheme,
                          icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
                          tooltip: isDarkMode ? "เปิด Light Mode" : "เปิด Dark Mode",
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    _buildInfoCard(Icons.phone_outlined, "Number", "062-832-3338"),
                    const SizedBox(height: 15),
                    _buildInfoCard(Icons.cake_outlined, "Birthday", "12 June 2006"),
                    const SizedBox(height: 15),
                    _buildInfoCard(Icons.location_on_outlined, "Address", "Ban Bueng, Chonburi, Thailand"),
                    const SizedBox(height: 15),
                    _buildInfoCard(Icons.school_outlined, "Education", "Eastern College of Technology             (E. Tech)"),
                    const SizedBox(height: 40),
                    // ปุ่มถัดไป
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: () => Navigator.pushNamed(context, '/second'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2D3142),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                        child: const Text("ถัดไป", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                      ),
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ส่วน Header (ไล่เฉดสี + รูปโปรไฟล์ + ชื่อ)
  Widget _buildHeader(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [const Color(0xFF1F1F1F), const Color(0xFF2D3142)] // สีเข้มสำหรับ Dark Mode
              : [const Color(0xFF2D3142), const Color(0xFF4F5D75)], // สีเดิมสำหรับ Light Mode
        ),
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(40), bottomRight: Radius.circular(40)),
      ),
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
      child: Column(
        children: [
          const Text("ข้อมูลส่วนตัว", style: TextStyle(fontSize: 24, fontWeight: FontWeight.w300, color: Colors.white70, letterSpacing: 1.2)),
          const SizedBox(height: 30),
          // รูปโปรไฟล์
          Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 10))],
            ),
            child: ClipOval(
              child: Image.network("https://i.pinimg.com/736x/5d/cc/68/5dcc689392f7079dfc8e4ccbec7f2816.jpg", width: 200, height: 200, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 25),
          const Text("Nantaphob Boonphorm", style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600, color: Colors.white)),
          const SizedBox(height: 8),
          const Text("Nantaphob.boonphorm@e-tech.ac.th", style: TextStyle(fontSize: 15, color: Colors.white70, fontWeight: FontWeight.w400)),
        ],
      ),
    );
  }

  // การ์ดข้อมูล (ไอคอน + หัวข้อ + รายละเอียด)
  Widget _buildInfoCard(IconData icon, String title, String subtitle) {
    return Builder(
        builder: (context) {
          final isDark = Theme.of(context).brightness == Brightness.dark;
          return Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1E1E1E) : Colors.white, // สีพื้นหลังตาม Theme
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(isDark ? 0.3 : 0.04), blurRadius: 10, offset: const Offset(0, 4))],
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: isDark ? const Color(0xFF2D2D2D) : const Color(0xFFF5F5F7), borderRadius: BorderRadius.circular(12)),
                  child: Icon(icon, size: 28, color: isDark ? Colors.white70 : const Color(0xFF2D3142)),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: TextStyle(fontSize: 13, color: isDark ? Colors.white60 : Colors.black45, fontWeight: FontWeight.w400)),
                      const SizedBox(height: 4),
                      Text(subtitle, style: TextStyle(fontSize: 16, color: isDark ? Colors.white : const Color(0xFF2D3142), fontWeight: FontWeight.w500)),
                    ],
                  ),
                ),
              ],
            ),
          );
        }
    );
  }
}

// ==================== หน้าที่สอง: โปรไฟล์สไตล์ Social Media ====================
class SecondPage extends StatefulWidget {
  final VoidCallback onToggleTheme; // Callback สำหรับสลับโหมด
  final bool isDarkMode; // สถานะ Dark Mode

  const SecondPage({super.key, required this.onToggleTheme, required this.isDarkMode});

  @override
  State<SecondPage> createState() => _SecondPageState();
}

class _SecondPageState extends State<SecondPage> {
  bool isFollowing = false; // สถานะการติดตาม

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF121212) : Colors.white, // สีพื้นหลังตาม Theme
      appBar: AppBar(
        backgroundColor: isDark ? const Color(0xFF121212) : Colors.white,
        elevation: 0,
        leading: IconButton(icon: Icon(Icons.arrow_back_ios_new, color: isDark ? Colors.white : Colors.black), onPressed: () => Navigator.pop(context)),
        actions: [
          IconButton(onPressed: widget.onToggleTheme, icon: Icon(widget.isDarkMode ? Icons.light_mode : Icons.dark_mode)),
          IconButton(icon: Icon(Icons.more_horiz, color: isDark ? Colors.white : Colors.black), onPressed: () {}),
          const SizedBox(width: 10)
        ],
      ),
      body: SingleChildScrollView(
        physics: const ClampingScrollPhysics(), // ปิดเอฟเฟกต์เด้ง
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ส่วนบน: รูปโปรไฟล์ + สถิติ
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  // รูปโปรไฟล์
                  Container(
                    width: 90,
                    height: 90,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: isDark ? Colors.grey.shade700 : Colors.grey.shade200, width: 1),
                      image: const DecorationImage(image: NetworkImage("https://i.pinimg.com/736x/5d/cc/68/5dcc689392f7079dfc8e4ccbec7f2816.jpg"), fit: BoxFit.cover),
                    ),
                  ),
                  const SizedBox(width: 20),
                  // สถิติ 3 ช่อง
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildStatItem("3", "กำลังติดตาม"),
                        _buildStatItem("555.5 M", "ผู้ติดตาม"),
                        _buildStatItem("777.7 M", "ถูกใจและบันทึก"),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),
            // ชื่อและรายละเอียด
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text("Mon Nantaphob", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black)),
                      const SizedBox(width: 5),
                      const Icon(Icons.verified, color: Colors.blue, size: 20), // ติ๊กถูกสีฟ้า
                    ],
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      Icon(Icons.music_note, size: 16, color: isDark ? Colors.grey[400] : Colors.grey[600]),
                      const SizedBox(width: 4),
                      Text("TSUBASA.753", style: TextStyle(fontSize: 14, color: isDark ? Colors.grey[400] : Colors.grey[600])),
                      Icon(Icons.arrow_drop_down, color: isDark ? Colors.grey[400] : Colors.black54),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // ปุ่มกด (ติดตาม / เพิ่มเพื่อน / แชร์)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          isFollowing = !isFollowing; // สลับสถานะ
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isFollowing
                            ? (isDark ? const Color(0xFF2D2D2D) : Colors.grey.shade200) // สีเทาเมื่อติดตามแล้ว
                            : const Color(0xFFFFF100), // สีเหลืองเมื่อยังไม่ติดตาม
                        foregroundColor: isFollowing
                            ? (isDark ? Colors.white : Colors.black)
                            : Colors.black,
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: Text(
                          isFollowing ? "ติดตามแล้ว" : "ติดตาม",
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  _buildIconButton(Icons.person_add_outlined, isDark),
                  const SizedBox(width: 8),
                  _buildIconButton(Icons.share_outlined, isDark),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Tab Menu
            const DefaultTabController(
              length: 2,
              child: Column(
                children: [
                  TabBar(
                    indicatorColor: Colors.yellow, // เปลี่ยนเส้นขีดเป็นสีเหลือง
                    labelColor: Colors.yellow, // สีไอคอนเมื่อเลือกเป็นสีเหลือง
                    unselectedLabelColor: Colors.grey,
                    tabs: [Tab(icon: Icon(Icons.grid_on)), Tab(icon: Icon(Icons.favorite_border))],
                  ),
                ],
              ),
            ),
            // Grid รูปภาพ
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 2,
              mainAxisSpacing: 2,
              childAspectRatio: 0.8,
              children: [
                Image.network("https://i.pinimg.com/736x/5a/4b/6c/5a4b6c494c49bbcfef7f50047a4bcbdd.jpg", fit: BoxFit.cover),
                Image.network("https://i.pinimg.com/736x/04/5b/cc/045bccec3a31990a656bc51c07f24dec.jpg", fit: BoxFit.cover),
                Image.network("https://i.pinimg.com/736x/36/e9/2f/36e92f15eed372e5ded1c7c4e358015f.jpg", fit: BoxFit.cover),
                Image.network("https://i.pinimg.com/736x/db/11/23/db1123a1c22d28854cb8838ae56376dc.jpg", fit: BoxFit.cover),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Widget สถิติ (ตัวเลข + ข้อความ)
  Widget _buildStatItem(String count, String label) {
    return Builder(
        builder: (context) {
          final isDark = Theme.of(context).brightness == Brightness.dark;
          return Column(
            children: [
              Text(count, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black)),
              const SizedBox(height: 2),
              Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          );
        }
    );
  }

  // ปุ่มไอคอน (กรอบเทา)
  Widget _buildIconButton(IconData icon, bool isDark) {
    return Container(
      decoration: BoxDecoration(border: Border.all(color: isDark ? Colors.grey.shade700 : Colors.grey.shade300), borderRadius: BorderRadius.circular(8)),
      child: IconButton(icon: Icon(icon, color: isDark ? Colors.white : Colors.black), onPressed: () {}),
    );
  }
}