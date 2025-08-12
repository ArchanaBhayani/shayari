import 'dart:math';

import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:love_shayari/AllData.dart';
import 'package:love_shayari/editPage.dart';
import 'package:share_plus/share_plus.dart';

class Shayari extends StatefulWidget {
  int catIndex ;
  int shayariIndex;

  Shayari(this.catIndex, this.shayariIndex, {super.key});

  @override
  State<Shayari> createState() => _ShayariState();
}

class _ShayariState extends State<Shayari> {

      int index = 0;
      List<String> taplist =['untap'];
      int? card;
      PageController pageController = PageController();

      @override
      void initState() {
        super.initState();
        pageController = PageController(initialPage: widget.shayariIndex);
      }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text(
          "Love Shayari",
          style: TextStyle(fontSize: 25, color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            height: 100,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                        showModalBottomSheet(
                            isScrollControlled: true,
                            isDismissible: true,
                            context: context,
                            builder: (context)
                            {
                                return GridView.builder(
                                itemCount: AllData.gradients.length,
                                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                              ),
                              itemBuilder: (context, index) {
                                  return InkWell(
                                  onTap: () {
                                  setState(() {
                                    card = index;
                                    Navigator.pop(context);
                                  });
                                  },
                                  child: Container(
                                    width: 50,
                                    height: 50,
                                    margin: EdgeInsets.all(10),
                                    padding: EdgeInsets.all(20),
                                    decoration: BoxDecoration(
                                    gradient: AllData.gradients[index],
                                    ),
                                    child: Text('😘😘🌹🙂🎀🍁प्यार मोहब्बत शायरी😘😘🌹🙂🎀🍁',
                                    style: TextStyle(color: Colors.white,fontSize: 15),
                                    textAlign: TextAlign.center,),
                                  ),
                                  );
                                 },
                               );
                              },
                        );
                  },
                  child: Icon(Icons.zoom_out_map_outlined, color: Colors.red),
                ),
                SizedBox(width: 20),
                Text("${widget.shayariIndex+1}/${AllData.data[widget.catIndex].length}"),
                SizedBox(width: 20),
                InkWell(
                  onTap:(){
                    setState((){
                      Random random = Random();
                      card = random.nextInt(AllData.gradients.length);
                    });
                  },
                  child: Icon(Icons.sync, color: Colors.deepPurple),
                ),
              ],
            ),
          ),
          Container(
            height: 400,
            child: PageView.builder(
            controller: pageController,
            itemCount: AllData.data[widget.catIndex].length,
            itemBuilder: (BuildContext context, int index) {
              return Container(
                // width: 300,
                decoration: BoxDecoration(color: card==null?Colors.pink:null,
                  gradient: card!=null?AllData.gradients[card!]:null,
                ),
                child: Text(
                  "😘😘🌹🙂🎀🍁\n"
                  "${AllData.data[widget.catIndex][widget.shayariIndex]} "
                  "\n😘😘🌹🙂🎀🍁",
                  style: TextStyle(fontSize: 25, color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              );
            },
              onPageChanged: (value) {
                widget.shayariIndex=value;
                setState(() {
                });
              },
            ),
          ),
          Container(
            margin: EdgeInsets.all(50),
            height: 50,
            color: Colors.green,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap:() async {
                    await FlutterClipboard.copy("${AllData.data[widget.catIndex][widget.shayariIndex]} ").then((value) {
                      Fluttertoast.showToast(
                          msg: "Copied",
                          toastLength: Toast.LENGTH_SHORT,
                          gravity: ToastGravity.BOTTOM,
                          timeInSecForIosWeb: 1,
                          backgroundColor: Colors.black26,
                          textColor: Colors.white,
                          fontSize: 16.0
                      );
                    },);
                  },
                  child: Icon(
                    Icons.file_copy,
                    color: Colors.white,
                  ),
                ),
                SizedBox(width: 30),
                InkWell(
                  onTap:() {
                    setState(() {
                      if(widget.shayariIndex > 0)
                      {
                        widget.shayariIndex--;
                        pageController.jumpToPage(widget.shayariIndex);
                      }
                    });
                  },
                  child: Icon(
                    Icons.arrow_back_ios_new_outlined,
                    color: Colors.white,
                  ),
                ),
                SizedBox(width: 20),
                InkWell(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) {
                          return editPage(widget.catIndex, index);
                        },
                      ),
                    );
                  },
                  onTapDown: (details) {
                    setState(() {
                      taplist[index] = "tap";
                    });
                  },
                  onTapUp: (details) {
                    setState(() {
                      taplist[index] = "untap";
                    });
                  },
                  onTapCancel: () {
                    setState(() {
                      taplist[index] = "untap";
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(color: Colors.white),
                    width: 30,
                    child: Icon(
                    Icons.design_services,
                    color: taplist[index] == "tap" ? Colors.red[400] : Colors.yellow,
                  ),
                ),
                ),
                SizedBox(width: 20),
                InkWell(
                  onTap: () {
                    setState(() {
                      if(widget.shayariIndex < AllData.data[widget.catIndex].length - 1)
                      {
                        widget.shayariIndex++;
                        pageController.jumpToPage(widget.shayariIndex);

                      }
                    });
                  },
                  child: Icon(
                    Icons.arrow_forward_ios_outlined,
                    color: Colors.white,
                  ),
                ),
                SizedBox(width: 20),
                InkWell(
                  onTap: () async {
                    await Share.share("${AllData.data[widget.catIndex][widget.shayariIndex]} ",subject: "This is an amazing shayari").then((value)
                    {
                      Fluttertoast.showToast(
                          msg: "Shared",
                          toastLength: Toast.LENGTH_SHORT,
                          gravity: ToastGravity.BOTTOM,
                          timeInSecForIosWeb: 1,
                          backgroundColor: Colors.black26,
                          textColor: Colors.white,
                          fontSize: 16.0
                      );
                    },
                    );
                  },
                  child: Icon(
                    Icons.share,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}