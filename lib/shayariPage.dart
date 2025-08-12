import 'package:flutter/material.dart';
import 'package:love_shayari/AllData.dart';
import 'package:love_shayari/Shayari.dart';

class shayariPage extends StatefulWidget {
   int catIndex;

  shayariPage(this.catIndex, {super.key});

  @override
  State<shayariPage> createState() => _shayariPageState();
}

class _shayariPageState extends State<shayariPage> {

      List<String> tapList = [];

      @override
      void initState()
      {
        super.initState();
        tapList = List.filled(AllData.data[widget.catIndex].length, "untap");
      }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Love Shayari",
          style: TextStyle(fontSize: 25, color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.green,
      ),
      body: ListView.builder(
        itemCount: AllData.data[widget.catIndex].length,
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) {
                return Shayari(widget.catIndex,index);
                 }
                )
              );
            },
            onTapDown: (details) {
              setState(() {
                tapList[index] = 'tap';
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
               }
              );
            },
            child: Card(
              color: tapList[index] == "tap" ? Colors.red[900] : Colors.pink,
              child: ListTile(
                title: Text(
                  '${AllData.data[widget.catIndex][index]}',
                  style: TextStyle(color: Colors.white, fontSize: 15),
                ),
                leading: Container(
                  width: 40,
                  height: 40,
                  child: Image.asset(
                    '${AllData.img[widget.catIndex][index]}',
                    fit: BoxFit.cover,
                  ),
                ),
                trailing: Icon(
                    Icons.arrow_forward_ios_outlined,
                    color: Colors.white),
              ),
            ),
          );
        },
      ),
    );
  }
}
