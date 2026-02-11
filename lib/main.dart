import 'package:flutter/material.dart';

// ฟังก์ชันหลักที่รันแอป
void main() => runApp(const MyApp());

// Widget หลักของแอป - ตั้งค่าสีและฟอนต์
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Prompt',
        scaffoldBackgroundColor: const Color(0xFFF5F5F7),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2D3142),
          primary: const Color(0xFF2D3142),
        ),
        useMaterial3: true,
      ),
      home: const ProfilePage(),
      routes: {
        '/social': (context) => const SocialProfilePage(),
      },
    );
  }
}

// ========================================
// หน้าโปรไฟล์หลัก
// ========================================
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(),
            _buildDetails(context),
          ],
        ),
      ),
    );
  }

  // ส่วนหัว - มีรูปและชื่อ
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.only(top: 60, bottom: 30, left: 20, right: 20), // ตัวกรอบสีน้ำเงว
      decoration: const BoxDecoration( // (ใช้คู่กับ Container) มีไว้ตกแต่ง
        gradient: LinearGradient(
          colors: [Color(0xFF2D3142), Color(0xFF4F5D75)],
          // begin: Alignment.topLeft,
          // end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
      ),
       child: const Column(
         children: [
           Text("ข้อมูลส่วนตัว", style: TextStyle(fontSize: 24, fontWeight: FontWeight.w300, color: Colors.white70)),
           SizedBox(height: 30),
           CircleAvatar(
             radius: 100,
             backgroundImage: NetworkImage("https://i.pinimg.com/736x/5d/cc/68/5dcc689392f7079dfc8e4ccbec7f2816.jpg"),
           ),
           SizedBox(height: 25),
           Text("Nantaphob Boonphorm", style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600, color: Colors.white)),
           SizedBox(height: 8),
          Text("Nantaphob.boonphorm@e-tech.ac.th", style: TextStyle(fontSize: 15, color: Colors.white70)),
         ],
       ),
    );
  }

  // ส่วนรายละเอียด - มีการ์ดข้อมูลและปุ่ม
  Widget _buildDetails(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, // สั่งให้ Widget ทุกตัวใน Column นี้ "ชิดซ้าย"
        children: [
          Text("รายละเอียด", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Theme.of(context).colorScheme.onSurface)),
          const SizedBox(height: 20),

          const InfoCard(icon: Icons.phone_outlined, title: "Number", subtitle: "062-832-3338"),
          const SizedBox(height: 15),
          const InfoCard(icon: Icons.cake_outlined, title: "Birthday", subtitle: "12 June 2006"),
          const SizedBox(height: 15),
          const InfoCard(icon: Icons.location_on_outlined, title: "Address", subtitle: "Ban Bueng, Chonburi, Thailand"),
          const SizedBox(height: 15),
          const InfoCard(icon: Icons.school_outlined, title: "Education", subtitle: "Eastern College of Technology (E. Tech)"),
          const SizedBox(height: 30),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/social'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                padding: const EdgeInsets.symmetric(vertical: 16),
                elevation: 2,
              ),
              child: const Text("ถัดไป", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
            ),
          ),
        ],
      ),
    );
  }
}

// ========================================
// การ์ดแสดงข้อมูล
// ========================================
class InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const InfoCard({super.key, required this.icon, required this.title, required this.subtitle}); // ตอนเรียกใช้ InfoCard ต้องใส่ข้อมูลทั้ง 3 นี้มาเสมอ ห้ามเว้นว่าง

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shadowColor: Colors.black.withOpacity(1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile( // จัดวางเนื้อหาเป็นแถว ประกอบด้วย 3 ส่วนหลักคือ leading (ซ้าย), title (กลางบน), subtitle (กลางล่าง)
        contentPadding: const EdgeInsets.symmetric(vertical: 2, horizontal: 16), // vertical = บนล่าง, horizontal = ซ้ายขวา
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: Theme.of(context).colorScheme.primary),
        ),
        title: Text(title, style: const TextStyle(fontSize: 14, color: Colors.black54)),
        subtitle: Text(subtitle, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Theme.of(context).colorScheme.primary)),
      ),
    );
  }
}

// ========================================
// หน้าโซเชียล
// ========================================
class SocialProfilePage extends StatefulWidget {
  const SocialProfilePage({super.key});

  @override
  State<SocialProfilePage> createState() => _SocialProfilePageState();
}

class _SocialProfilePageState extends State<SocialProfilePage> {
  bool isFollowing = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfileHeader(),
            const SizedBox(height: 15),
            _buildUserInfo(),
            const SizedBox(height: 20),
            _buildButtons(),
            const SizedBox(height: 20),
            _buildPhotoGrid(),
          ],
        ),
      ),
    );
  }

  // AppBar ด้านบน
  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      // elevation: 0,
      leading: IconButton(
        icon: Icon(Icons.arrow_back_ios_new, color: Theme.of(context).colorScheme.onSurface),
        onPressed: () => Navigator.pop(context),
      ),
      actions: [
        IconButton(icon: Icon(Icons.more_horiz, color: Theme.of(context).colorScheme.onSurface), onPressed: () {}),
      ],
    );
  }

  // รูปโปรไฟล์และสถิติ
  Widget _buildProfileHeader() {
    return Row(
      children: [
        const CircleAvatar(
          radius: 45,
          backgroundImage: NetworkImage("https://i.pinimg.com/736x/5d/cc/68/5dcc689392f7079dfc8e4ccbec7f2816.jpg"),
        ),
        const SizedBox(width: 10),
        Expanded( // ทำให้สถิติทั้ง 3 ช่องแบ่งพื้นที่กันอย่างสวยงาม
          child: Row(
            children: [
              const Expanded(child: StatItem(count: "3", label: "กำลังติดตาม")),
              _verticalDivider(),
              const Expanded(child: StatItem(count: "555.5M", label: "ผู้ติดตาม")),
              _verticalDivider(),
              const Expanded(child: StatItem(count: "777.7M", label: "ถูกใจ")),
            ],
          ),
        ),
      ],
    );
  }

  // เส้นแบ่งระหว่างสถิติ
  Widget _verticalDivider() {
    return Container(
      width: 1,
      height: 40,
      color: Colors.grey.shade300,
    );
  }

  // ชื่อและข้อมูล
  Widget _buildUserInfo() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text("Mon Nantaphob", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(width: 5),
            Icon(Icons.verified, color: Colors.blue, size: 20),
          ],
        ),
        SizedBox(height: 5),
        Row(
          children: [
            Icon(Icons.music_note, size: 16, color: Colors.grey),
            SizedBox(width: 4),
            Text("TSUBASA.753", style: TextStyle(fontSize: 14, color: Colors.grey)),
            Icon(Icons.arrow_drop_down, color: Colors.black54),
          ],
        ),
      ],
    );
  }

  // ปุ่มติดตาม แชร์ เพิ่มเพื่อน
  Widget _buildButtons() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: () => setState(() => isFollowing = !isFollowing), // Toggle (สลับค่า)
            style: ElevatedButton.styleFrom(
              // elevation: 2,
              backgroundColor: isFollowing ? Colors.grey.shade200 : const Color(0xFFFFF100),
              foregroundColor: Colors.black,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
            child: Text(isFollowing ? "ติดตามแล้ว" : "ติดตาม", style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
        ),
        const SizedBox(width: 8),
        IconButton(
          icon: const Icon(Icons.person_add_outlined),
          onPressed: () {},
          style: IconButton.styleFrom(side: BorderSide(color: Colors.grey.shade300), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
        ),
        const SizedBox(width: 8),
        IconButton(
          icon: const Icon(Icons.share_outlined),
          onPressed: () {},
          style: IconButton.styleFrom(side: BorderSide(color: Colors.grey.shade300), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
        ),
      ],
    );
  }

  // กริดรูปภาพ
  Widget _buildPhotoGrid() {
    final photos = [
      "https://i.pinimg.com/736x/5a/4b/6c/5a4b6c494c49bbcfef7f50047a4bcbdd.jpg",
      "https://i.pinimg.com/736x/04/5b/cc/045bccec3a31990a656bc51c07f24dec.jpg",
    ];

    return GridView.builder(
      shrinkWrap: true, // หดตัวลงมาให้พอดีกับจำนวนรูปที่มี
      physics: const NeverScrollableScrollPhysics(), // เพื่อให้เราสามารถใช้นิ้วเลื่อน "ทั้งหน้าจอ" ขึ้นลงได้อย่างลื่นไหล โดยไม่ไปติดขัดกับการเลื่อนข้างในตารางรูปภาพ
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 2, // แนวนอน
        mainAxisSpacing: 2,
        childAspectRatio: 0.8,
      ),
      itemCount: photos.length,
      itemBuilder: (context, index) {
        return Image.network(
          photos[index],
          fit: BoxFit.cover,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return Container(color: Colors.grey.shade200, child: const Center(child: CircularProgressIndicator()));
          },
          errorBuilder: (context, error, stackTrace) {
            return Container(color: Colors.grey.shade300, child: const Icon(Icons.error));
          },
        );
      },
    );
  }
}

// ========================================
// แสดงสถิติ
// ========================================
class StatItem extends StatelessWidget {
  final String count;
  final String label;

  const StatItem({super.key, required this.count, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(count, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 14, color: Colors.grey)),
      ],
    );
  }
}
