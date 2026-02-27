import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Mini Slambook App', 
            style: TextStyle(color: Colors.deepOrangeAccent, fontWeight: FontWeight.bold)),
          centerTitle: true,
          backgroundColor: Colors.white,
          elevation: 2,
        ),
        body: SingleChildScrollView(
          child: Column(
            children: const [
              ProfileCard(
                name: "Dominic Jude Cayago Seguin",
                nickname: "Dom",
                info: "Birthday: Oct 27, 2005 • Age: 20\nZodiac Sign: Scorpio\nFavorite Food: Carbonara\nFavorite Movie: Hunger Games and Wicked\nFavorite Hobby: Games",
                bgColor: Color.fromARGB(255, 223, 106, 10),
                profileImg: "assets/dom.png", 
                songTitle: "Mystery of Love",
                albumArt: "assets/amyst.png",
              ),
              ProfileCard(
                name: "Denise Marielle Palaganas Luntao",
                nickname: "Dikya",
                info: "Birthday: Aug 24, 2004 • Age: 21\nZodiac Sign: Virgo\nFavorite Food: Carbonara\nFavorite Movie: Barcelona\nFavorite Hobby: Playing Volleyball",
                bgColor: Color.fromARGB(255, 194, 69, 216),
                profileImg: "assets/dikya.png", 
                songTitle: "Crybaby",
                albumArt: "assets/asoz.png",
                selfieImg: "assets/selfiewdikya.jfif",
                galaImg: "assets/galawdikya.jfif",
              ),
              ProfileCard(
                name: "Myra Angela Rodrigo Geanga",
                nickname: "Mymy",
                info: "Birthday: June 23, 2001 • Age: 24\nZodiac Sign: Cancer\nFood: Adobo\nFavorite Movie: Harry Potter Series\nFavorite Hobby: Online Games",
                bgColor: Color.fromARGB(255, 194, 7, 26),
                profileImg: "assets/myra.png",
                songTitle: "Lips of an Angel",
                albumArt: "assets/alips.jpg",
                selfieImg: "assets/selfiewmyra.jpg",
                galaImg: "assets/galawmyra.jpg",
              ),
              ProfileCard(
                name: "Nicole Ariston Martinez",
                nickname: "Kol",
                info: "Birthday: Aug 15, 2004 • Age: 21\nZodiac Sign: Leo\nFavorite Food: Sinigang\nFavorite Movie: Shes dating the gangster\nFavorite Hobby: K-Drama",
                bgColor: Color.fromARGB(255, 243, 157, 187),
                profileImg: "assets/nicole.png", 
                songTitle: "Red",
                albumArt: "assets/ared.png",
                selfieImg: "assets/selfiewnicole.jfif",
                galaImg: "assets/galawnicole.jpg",
              ),
              ProfileCard(
                name: "Hannah Gabrielle Diamos",
                nickname: "Brie",
                info: "Birthday: Sept 14, 2003 • Age: 22\nZodiac Sign: Virgo\nFavorite Food: Adobo\nFavorite Movie: Titanic\nFavorite Hobby: Scatter",
                bgColor: Color.fromARGB(255, 147, 198, 240),
                profileImg: "assets/hannah.png",
                songTitle: "Iris",
                albumArt: "assets/airis.png",
                selfieImg: "assets/selfiewhannah.png",
                galaImg: "assets/galawhannah.jfif",
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProfileCard extends StatelessWidget {
  final String name, nickname, info, profileImg, songTitle, albumArt;
  final String? selfieImg, galaImg; 
  final Color bgColor;

  const ProfileCard({
    super.key,
    required this.name,
    required this.nickname,
    required this.info,
    required this.bgColor,
    required this.profileImg,
    required this.songTitle,
    required this.albumArt,
    this.selfieImg, 
    this.galaImg,   
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bgColor.withOpacity(0.85),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 5))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 35, 
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: 33,
                  backgroundImage: AssetImage(profileImg),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white)),
                    Text("Nickname: $nickname", style: const TextStyle(fontStyle: FontStyle.italic, color: Colors.white70, fontSize: 12)),
                    const Divider(color: Colors.white30, height: 15),
                    Text(info, style: const TextStyle(color: Colors.white, fontSize: 12, height: 1.4)),
                  ],
                ),
              ),
            ],
          ),
          if (selfieImg != null && galaImg != null) ...[
            const SizedBox(height: 20),
            const Text("MEMORIES", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 1.2)),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      AspectRatio(
                        aspectRatio: 3 / 4, 
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Container(
                            color: Colors.black.withOpacity(0.1), 
                            child: Image(
                              image: AssetImage(selfieImg!), 
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "FAVORITE SELFIE", 
                        style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.white),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    children: [
                      AspectRatio(
                        aspectRatio: 3 / 4, 
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Container(
                            color: Colors.black.withOpacity(0.1),
                            child: Image(
                              image: AssetImage(galaImg!), 
                              fit: BoxFit.cover, 
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "FAVORITE GALA", 
                        style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.white),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.2),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image(image: AssetImage(albumArt), width: 45, height: 45, fit: BoxFit.cover),
                ),
                const SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("FAVORITE SONG", style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold, color: Colors.white60)),
                    Text(songTitle, style: const TextStyle(fontSize: 14, color: Colors.white, fontWeight: FontWeight.w500)),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.play_circle_fill, size: 32, color: Colors.white),
              ],
            ),
          )
        ],
      ),
    );
  }
}