import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:sih_2k25/downloaded_pdfs.dart';
import 'package:sih_2k25/simulation.dart';
import 'package:sih_2k25/unity_splash_screen.dart';
import 'package:lottie/lottie.dart';

class ChapterDetailPage extends StatelessWidget {
  final String chapterName;

  const ChapterDetailPage({super.key, required this.chapterName});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          chapterName,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor:  Color.fromARGB(255, 26, 117, 245),
        iconTheme: IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.download, color: Colors.white),
            onPressed: () {
              if (!downloadedPdfs.contains(chapterName)) {
                downloadedPdfs.add(chapterName);
              }
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Downloading $chapterName...")),
              );
            },
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          color : Colors.white,
        ),
        child: SafeArea(
          child: Column(
            //crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Spacer header padding
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),

              // Scrollable body
              Expanded(
                child: SingleChildScrollView(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// ----------- TOPIC 1 CONTAINER (3D) -----------
                      Container(
                        margin: const EdgeInsets.symmetric(vertical: 10),
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF90CAF9), Color(0xFFBBDEFB)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black26,
                              offset: Offset(4, 4),
                              blurRadius: 8,
                            ),
                            BoxShadow(
                              color: Colors.white70,
                              offset: Offset(-4, -4),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'topic1'.tr(),
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'content1'.tr(),
                              style: const TextStyle(fontSize: 16, height: 1.5),
                            ),
                            const SizedBox(height: 10),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.asset(
                                'assets/images/science_motion.png',
                              ),
                            ),
                          ],
                        ),
                      ),

                      /// ----------- TOPIC 2 CONTAINER (3D) -----------
                      Container(
                        margin: const EdgeInsets.symmetric(vertical: 10),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFA5D6A7), Color(0xFFC8E6C9)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black26,
                              offset: Offset(4, 4),
                              blurRadius: 8,
                            ),
                            BoxShadow(
                              color: Colors.white70,
                              offset: Offset(-4, -4),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'topic2'.tr(),
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'content2'.tr(),
                              style: const TextStyle(fontSize: 16, height: 1.5),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 50),
                      const Text(
                        'Quiz Quest',
                        style: TextStyle(
                          fontFamily: 'Barlow',
                          fontWeight: FontWeight.w700,
                          fontSize: 20,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Quiz Quest Card
                      Card(
                        color: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 3,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(15),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const UnitySplashPage(),
                              ),
                            );
                          },
                          child: SizedBox(
                            width: screenWidth,
                            child: Column(
                              children: [
                                SizedBox(
                                  height: 180,
                                  child: Image.asset(
                                    'assets/images/quizquest.png',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 50),
                      const Text(
                        '3D Animations',
                        style: TextStyle(
                          fontFamily: 'Barlow',
                          fontWeight: FontWeight.w700,
                          fontSize: 20,
                        ),
                      ),
                      const SizedBox(height: 20),

                      Container(
                        width: double.infinity,
                        color: Colors.black,
                        child: IconButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => TechStackCloud(),
                              ),
                            );
                          },
                          icon: Lottie.asset('assets/lottie/rotation.json'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
