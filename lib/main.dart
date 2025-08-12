import 'package:flutter/material.dart';
import 'package:love_shayari/shayariPage.dart';
import 'package:permission_handler/permission_handler.dart';

void main() {
  runApp(MaterialApp(
    home: MyApp(),
  ));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyApp();
}

class _MyApp extends State<MyApp> {
  List<String> img = ['image/1.jpg', 'image/6.jpeg', 'image/4.jpeg', 'image/5.jpg', 'image/3.jpg',
    'image/11.jpeg', 'image/12.jpg', 'image/13.jpg', 'image/15.jpeg', 'image/16.jpeg', 'image/17.jpg',
     'image/18.jpeg', 'image/19.jpeg', 'image/111.jpeg', 'image/133.jpeg'];

  List<String> des = ['शुभकामाए शायरी', 'दोस्ती शायरी', 'मजेदार शायरी', 'भगवान शायरी', 'प्रेरणा स्त्रोत शायरी', 'जीवन शायरी',
    'मोहब्बत शायरी', 'यादे शायरी', 'अन्य शायरी', 'राजनीति शायरी', 'प्रेम शायरी', 'दर्द शायरी', 'शराब शायरी', 'बेवफा शायरी',
    'जन्मदिन शायरी', 'होली शायरी'];

  List<String> tapList = [];
  @override
  void initState() {
    super.initState();
    getPermissions();
    tapList = List.filled(des.length, "untap");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text(
          'Love Shayari',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
      body: Column(
        children: [
          Card(
            color: Colors.pink,
            child: ListTile(
              title: Center(
                child: Text(
                  'नए साल की हार्दिक शुभकामनाएं शायरी',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: img.length,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) {
                      return shayariPage(index);
                       }
                      )
                    );
                  },
                  onTapDown: (details) {
                    setState(() {
                      tapList[index] = "tap";
                    });
                  },
                  onTapUp: (details) {
                    setState(() {
                      tapList[index] = "untap";
                    });
                  },
                  onTapCancel: () {
                    setState(() {
                      tapList[index] = "untap";
                    });
                  },
                  child: Card(
                    color: tapList[index]=="tap"?Colors.pink:Colors.white,
                    child: ListTile(
                      title: Text(
                        '${des[index]}',
                        style: TextStyle(
                            color: Colors.green,
                            fontSize: 15
                        ),
                      ),
                      leading: Container(
                        width: 40,
                        height: 40,
                        child: Image.asset(
                          '${img[index]}',
                          fit: BoxFit.cover,
                        ),
                      ),
                      trailing: tapList[index] == "tap"
                          ? Icon(
                        Icons.arrow_forward_ios_outlined,
                        color: Colors.grey,
                      ):null,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
  Future<void> getPermissions()
  async {
    var status = await Permission.storage.status;

    if(status.isDenied)
      {
        Map<Permission, PermissionStatus> status = await [
          Permission.location,
          Permission.storage,
        ].request();
        // print(statuses[Permission.photos]);
      }
  }
}