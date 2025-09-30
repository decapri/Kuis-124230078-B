import 'package:flutter/material.dart';
import 'package:template_quiz_mobile_si_b/models/game_model.dart';
import 'package:template_quiz_mobile_si_b/ui/detail_page.dart';
import 'package:template_quiz_mobile_si_b/ui/login_page.dart';

class HomePage extends StatelessWidget {
  final String username;
  const HomePage({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // backgroundColor: const Color(0xFFFF4081),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Welcome,",
              style: const TextStyle(fontSize: 17, color: Colors.black),
            ),
            Text(
              "$username",
              style: TextStyle(fontSize: 14, color: Colors.black),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return LoginPage();
                  },
                ),
                (route) => false,
              );
            },
            icon: Icon(Icons.group),
          ),
        ],
      ),


     body: Column(
        children: [
          const SizedBox(height: 10),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),
              // 2. GridView Responsif: Menggunakan LayoutBuilder untuk menentukan jumlah kolom
              child: LayoutBuilder(
                builder: (context, constraints) {
                  // Hitung jumlah kolom: 3 kolom jika lebar > 600, selain itu 2 kolom
                  final crossAxisCount = constraints.maxWidth > 600 ? 2 : 1;
                  return GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      // Rasio aspek item untuk memastikan tombol "Pesan" terlihat
                      childAspectRatio: 0.75, 
                    ),
                    itemBuilder: (context, index) {
                      return _gameList(context, index);
                    },
                    itemCount: GameModel.gameList.length,
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _gameList(BuildContext context, int index) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return DetailPage(index: index);
            },
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.3),
              blurRadius: 5,
              offset: const Offset(2, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
              child: Image.network(
                GameModel.gameList[index].gameImg,
                fit: BoxFit.cover,
                height: 90, 
                width: double.infinity,
              ),
            ),
            Expanded( 
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      GameModel.gameList[index].gameName,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                      maxLines: 1, 
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text("${GameModel.gameList[index].gamePublisher}-${GameModel.gameList[index].gamePublishDate}"),
                    Text(GameModel.gameList[index].gameDesc),
                    Row(
                      children: [
                         IconButton(onPressed: (){}, 
                    icon: Icon(Icons.thumb_up,
                    color: Colors.grey,
                    )
                    ),
                    Text("${GameModel.gameList[index].totalLike}"),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

