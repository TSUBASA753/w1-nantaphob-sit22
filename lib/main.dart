import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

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
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const MyHomePage(),
        '/second': (context) => const SecondPage(),
      },
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  Widget _buildInfoCard(IconData icon, String title, String subtitle) {
    const cardColor = Colors.white;
    const iconContainerColor = Color(0xFFF5F5F7);
    const primaryColor = Color(0xFF2D3142);
    const titleColor = Colors.black45;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: iconContainerColor, borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, size: 28, color: primaryColor),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 13, color: titleColor, fontWeight: FontWeight.w400)),
                const SizedBox(height: 4),
                Text(subtitle, style: const TextStyle(fontSize: 16, color: primaryColor, fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF2D3142), Color(0xFF4F5D75)],
        ),
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(40), bottomRight: Radius.circular(40)),
      ),
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
      child: const Column(
        children: [
          Text("ข้อมูลส่วนตัว", style: TextStyle(fontSize: 24, fontWeight: FontWeight.w300, color: Colors.white70, letterSpacing: 1.2)),
          SizedBox(height: 30),
          SizedBox(
            width: 200,
            height: 200,
            child: ClipOval(
              child: Image(image: NetworkImage("https://i.pinimg.com/736x/5d/cc/68/5dcc689392f7079dfc8e4ccbec7f2816.jpg"), fit: BoxFit.cover),
            ),
          ),
          SizedBox(height: 25),
          Text("Nantaphob Boonphorm", style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600, color: Colors.white)),
          SizedBox(height: 8),
          Text("Nantaphob.boonphorm@e-tech.ac.th", style: TextStyle(fontSize: 15, color: Colors.white70, fontWeight: FontWeight.w400)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildHeader(context),
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "รายละเอียด",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Theme.of(context).colorScheme.onSurface),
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
}

class SecondPage extends StatefulWidget {
  const SecondPage({super.key});

  @override
  State<SecondPage> createState() => _SecondPageState();
}

class _SecondPageState extends State<SecondPage> {
  bool isFollowing = false;

  Widget _buildStatItem(String count, String label) {
    const textColor = Colors.black;
    return Column(
      children: [
        Text(count, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textColor)),
        const SizedBox(height: 2),
      ],
    );
  }

  Widget _buildIconButton(IconData icon) {
    return Container(
      decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(8)
      ),
      child: IconButton(
          icon: Icon(icon, color: Colors.black),
          onPressed: () {}
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const backgroundColor = Colors.white;
    const textColor = Colors.black;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: textColor),
            onPressed: () => Navigator.pop(context)
        ),
        actions: [
          IconButton(
              icon: const Icon(Icons.more_horiz, color: textColor),
              onPressed: () {}
          ),
          const SizedBox(width: 10)
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Container(
                    width: 90,
                    height: 90,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.grey.shade200, width: 1),
                      image: const DecorationImage(image: NetworkImage("https://i.pinimg.com/736x/5d/cc/68/5dcc689392f7079dfc8e4ccbec7f2816.jpg"), fit: BoxFit.cover),
                    ),
                  ),
                  const SizedBox(width: 20),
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
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text("Mon Nantaphob", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textColor)),
                      const SizedBox(width: 5),
                      const Icon(Icons.verified, color: Colors.blue, size: 20),
                    ],
                  ),
                  const SizedBox(height: 5),
                  const Row(
                    children: [
                      Icon(Icons.music_note, size: 16, color: Colors.grey),
                      SizedBox(width: 4),
                      Text("TSUBASA.753", style: TextStyle(fontSize: 14, color: Colors.grey)),
                      Icon(Icons.arrow_drop_down, color: Colors.black54),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          isFollowing = !isFollowing;
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isFollowing ? Colors.grey.shade200 : const Color(0xFFFFF100),
                        foregroundColor: Colors.black,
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
                  _buildIconButton(Icons.person_add_outlined),
                  const SizedBox(width: 8),
                  _buildIconButton(Icons.share_outlined),
                ],
              ),
            ),
            const SizedBox(height: 20),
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
              ],
            ),
          ],
        ),
      ),
    );
  }
}