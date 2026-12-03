import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ListViewSeparated(),
    );
  }
}

class ListViewSeparated extends StatelessWidget {
  const ListViewSeparated({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {

    final List<Map<String, String>> users = [
      {
        'name': 'Dara',
        'email': 'dara@gmail.com',
        'avatarUrl':
            'https://images.vexels.com/content/145908/preview/male-avatar-maker-2a7919.png',
      },
      {
        'name': 'Theary',
        'email': 'theary12@gmail.com',
        'avatarUrl':
            'https://images.vexels.com/media/users/3/145922/raw/eb6591b54b2b6462b4c22ec1fc4c36ea-female-avatar-maker.jpg'
      },
      {
        'name': 'Bopha',
        'email': 'bopha33@gmail.com',
        'avatarUrl':
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSRJXaJ3_r9Cm7C-q_vfhIFNEZ_p5zSYENp0NFIIxjexhLAtp5-0OVBeMjfMgGuglw7-O0&usqp=CAU'
      },
      {
        'name': 'Yimm',
        'email': 'yimma12@gmail.com',
        'avatarUrl': 'https://avatar.iran.liara.run/public/boy'
      },
      {
        'name': 'Kanha',
        'email': 'kanh323f@gmail.com',
        'avatarUrl': 'https://avatar.iran.liara.run/public/girl'
      },
    ];

    return Scaffold(
      body: ListView.separated(
        itemBuilder: (context, index){
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(users[index]['avatarUrl']!),
            ),
            title: Text(users[index]['name']!),
            subtitle: Text(users[index]['email']!),
          );
        },
        separatorBuilder: (context, index){
          return Divider(); // line
        },
        itemCount: users.length,
      ),
    );
  }
}
