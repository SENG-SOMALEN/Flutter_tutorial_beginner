import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: DrawerWidget());
  }
}

class DrawerWidget extends StatelessWidget {
  const DrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('AppBar')),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // ## Drawer Header
            // DrawerHeader(
            //   child: Column(
            //     crossAxisAlignment: CrossAxisAlignment.start,
            //     children: [
            //       CircleAvatar(
            //         radius: 30,
            //         backgroundImage: NetworkImage('https://images.vexels.com/content/145908/preview/male-avatar-maker-2a7919.png'),
            //       ),
            //       Text('Dara')
            //     ],
            //   ),
            // ),

            // ## UserAccountDrawerHeader
            UserAccountsDrawerHeader(
              otherAccountsPictures: [
                CircleAvatar(
                  backgroundImage: NetworkImage('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSOYvQs_n_fIqfduy9oMhjkC2OQ5bZf2kUroJVvn8xq7dpvtyk42QMdGhLd&s=10'),
                ),
                CircleAvatar(
                  backgroundImage: NetworkImage('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT5HSP77049P2mi55WCysTH8IiKW44Z19BU-Kaue2H7UvqImlDeV47YUWw&s=10'),
                )
              ],
              accountName: Text('Dara'),
              accountEmail: Text('dara@email.com'),
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(
                    'https://static.vecteezy.com/system/resources/thumbnails/054/876/032/small/mirror-image-snow-capped-mountain-peaks-reflected-in-pristine-lake-free-photo.jpg',
                  ),
                  fit: BoxFit.fill,
                  opacity: 0.5
                ),
              ),
              currentAccountPicture: CircleAvatar(
                backgroundImage: NetworkImage(
                  'https://images.vexels.com/content/145908/preview/male-avatar-maker-2a7919.png',
                ),
                radius: 10,
              ),
            ),
            ListTile(title: Text('My file'), leading: Icon(Icons.folder)),
            ListTile(title: Text('Backups'), leading: Icon(Icons.backup)),
            ListTile(title: Text('setting'), leading: Icon(Icons.settings)),
            Builder(
              builder: (context) {
                return ListTile(
                  title: Text('Cloes Menu'),
                  leading: Icon(Icons.close),
                  onTap: () {
                    Scaffold.of(context).closeDrawer();
                  },
                );
              },
            )
          ],
        ),
      ),
    );
  }
}
