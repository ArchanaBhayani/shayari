import 'dart:io';
import 'dart:math';

import 'package:external_path/external_path.dart';
import 'package:flutter/material.dart';
import 'package:love_shayari/AllData.dart';
import 'package:share_plus/share_plus.dart';
import 'package:widgets_to_image/widgets_to_image.dart';

class editPage extends StatefulWidget {
  int catIndex;
  int shayariIndex;

  editPage(this.catIndex, this.shayariIndex, {super.key});

  @override
  State<editPage> createState() => _editPageState();
}

class _editPageState extends State<editPage> {
  int? bgColor, fnColor, Index, card,fonts;
  double size = 30;

  List<String> tapList=['untap'];

  WidgetsToImageController imageController = WidgetsToImageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text(
          "Love Shayari",
          style: TextStyle(
              fontSize: 25, color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: WidgetsToImage(
                  controller: imageController,
                  child: Container(
                    margin: EdgeInsets.all(50),
                    padding: EdgeInsets.all(10),
                    width: 300,
                    decoration:  BoxDecoration(
                      color: bgColor == null ? Colors.red[700] : AllData.colors[bgColor!],
                      gradient: card != null ? AllData.gradients[card!] : null,
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Text(
                        "${ Index != null && Index != -1 ? AllData.emojiList[Index!] : ''}"
                            "\n${AllData.data[widget.catIndex][widget.shayariIndex]}\n"
                            "${ Index != null && Index != -1 ? AllData.emojiList[Index!] : ''}",
                        style: TextStyle(
                          fontFamily: '${fonts != null? AllData.fonts[fonts!]:''}',
                          fontSize: size,
                          color: fnColor == null
                              ? Colors.white
                              : AllData.texts[fnColor!],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.all(10),
              padding: EdgeInsets.all(10),
              color: Colors.black87,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        margin: EdgeInsets.all(10),
                        color: Colors.white,
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              Random random = Random();
                              card = random.nextInt(AllData.gradients.length);
                            });
                          },
                          child: Icon(Icons.sync, color: Colors.deepPurple),
                        ),
                      ),
                      Container(
                        color: Colors.white,
                        child: InkWell(
                          onTap: () {
                            showModalBottomSheet(
                              isScrollControlled: true,
                              isDismissible: true,
                              context: context,
                              builder: (context) {
                                return GridView.builder(
                                  itemCount: AllData.gradients.length,
                                  gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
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
                                        child: Text(
                                          '😘😘🌹🙂🎀🍁प्यार मोहब्बत शायरी😘😘🌹🙂🎀🍁',
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 15),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                            );
                          },
                          child: Icon(Icons.zoom_out_map_outlined,
                              color: Colors.red),
                        ),
                      )
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      InkWell(
                        onTap: () {
                          showModalBottomSheet(
                            scrollControlDisabledMaxHeightRatio: 0.2,
                            // isScrollControlled: true,
                            // useSafeArea: true,
                            context: context,
                            builder: (context) {
                              return GridView.builder(
                                itemCount: AllData.colors.length,
                                gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 8,
                                  crossAxisSpacing: 10,
                                  mainAxisSpacing: 10,
                                ),
                                itemBuilder: (context, index) {
                                  return InkWell(
                                    onTap: () {
                                      setState(() {
                                        bgColor = index;
                                        Navigator.pop(context);
                                      });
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
                                    child: Container(
                                      padding: EdgeInsets.all(5),
                                      // color: tapList[index]=='tap'? Colors.red : AllData.colors[i],
                                      color:AllData.colors[index],
                                    ),
                                  );
                                },
                              );
                            },
                          );
                        },
                        child: Container(
                          padding: EdgeInsets.all(5),
                          width: 90,
                          color: Colors.red,
                          child: Text(
                            'BackGround',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          showModalBottomSheet(
                            scrollControlDisabledMaxHeightRatio: 0.2,
                            context: context,
                            builder: (context) {
                              return GridView.builder(
                                itemCount: AllData.texts.length,
                                gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 9,
                                  crossAxisSpacing: 10,
                                  mainAxisSpacing: 10,
                                ),
                                itemBuilder: (context, index) {
                                  return InkWell(
                                    onTap: () {
                                      setState(() {
                                        fnColor = index;
                                        Navigator.pop(context);
                                      });
                                    },
                                    onTapDown: (details) {
                                      setState(() {
                                        tapList[index] = "tap";
                                      });
                                    },
                                    onTapUp: (details) {
                                      setState(() {
                                        tapList[index] = "tap";
                                      });
                                    },
                                    onTapCancel: () {
                                      setState(() {
                                        tapList[index] = "untap";
                                      });
                                    },
                                    child: Container(
                                      color: AllData.texts[index],
                                    ),
                                  );
                                },
                              );
                            },
                          );
                        },
                        child: Container(
                          padding: EdgeInsets.all(5),
                          width: 90,
                          margin: EdgeInsets.all(5),
                          color: Colors.red,
                          child: Text(
                            'Text Color',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () async {
                          final bytes = await imageController.capture();
                          print("Image = $bytes");
                          var path = await ExternalPath.getExternalStoragePublicDirectory(ExternalPath.DIRECTORY_DOWNLOADS);
                          path=path+"/images";
                          print("Path = $path");
                          Directory dir = Directory(path);
                          if(!await dir.exists())
                          {
                              dir.create();
                          }

                          File file =File("${dir.path}/1.png");

                          file.writeAsBytesSync(bytes!);

                          XFile xfile = XFile(file.path);

                          await Share.shareXFiles([xfile],text: "hello this is an amazing shayari");

                        },
                        child: Container(
                          padding: EdgeInsets.all(5),
                          width: 90,
                          margin: EdgeInsets.all(5),
                          color: Colors.red,
                          child: Text(
                            'Share',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      )
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      InkWell(
                        onTap: () {
                          showModalBottomSheet(
                            scrollControlDisabledMaxHeightRatio: 0.1,
                            context: context,
                            builder: (context) {
                              return ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: AllData.fonts.length,
                                itemBuilder: (context, index) {
                                  return InkWell(
                                    onTap: () {
                                      setState(() {
                                        fonts = index;
                                      });
                                      Navigator.pop(context);
                                    },
                                    child: Container(
                                      margin: EdgeInsets.all(10),
                                      padding: EdgeInsets.all(10),
                                      color: Colors.pink,
                                      child: Text(' शायरी ',
                                        style: TextStyle(
                                          fontFamily: AllData.fonts[index],
                                          fontSize: 15,
                                          color: Colors.white,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                          );
                        },
                        child: Container(
                          padding: EdgeInsets.all(5),
                          width: 90,
                          color: Colors.red,
                          child: Text(
                            'Font',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          showModalBottomSheet(
                            scrollControlDisabledMaxHeightRatio: 0.3,
                            backgroundColor: Colors.black26,
                            context: context,
                            builder: (context) {
                              return ListView.builder(
                                itemCount: AllData.emojiList.length,
                                itemBuilder: (context, index) {
                                  return InkWell(
                                    onTap: () {
                                      setState(()
                                      {
                                        if(index == AllData.emojiList.length - 1)
                                        {
                                          Index = -1;
                                        }
                                        else
                                        {
                                          Index = index;
                                        }
                                      });
                                      Navigator.pop(context);
                                    },
                                    child: Container(
                                      height: 40,
                                      margin: EdgeInsets.all(10),
                                      padding: EdgeInsets.all(5),
                                      child: Text(
                                        '${AllData.emojiList[index]}',
                                        style: TextStyle(fontSize: 20),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                          );
                        },
                        child: Container(
                          padding: EdgeInsets.all(5),
                          width: 90,
                          margin: EdgeInsets.all(5),
                          color: Colors.red,
                          child: Text(
                            'Emoji',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          showModalBottomSheet(
                            scrollControlDisabledMaxHeightRatio: 0.2,
                            context: context,
                            builder: (context) {
                              return Slider(
                                min: 10,
                                max: 100,
                                value: size,
                                onChanged: (value) {
                                  print("size = $size");
                                  setState(() {
                                    size=value;
                                  });
                                  // setState1(() {
                                  // });
                                },
                              );
                            },
                          );
                        },
                        child: Container(
                          padding: EdgeInsets.all(5),
                          width: 90,
                          margin: EdgeInsets.all(5),
                          color: Colors.red,
                          child: Text(
                            'TextSize',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
    );
  }
}
