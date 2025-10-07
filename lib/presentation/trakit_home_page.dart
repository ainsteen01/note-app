import 'dart:core';
import 'package:flutter/material.dart';
import 'package:track_it/presentation/note_page.dart';
import 'package:track_it/services/hive_services.dart';

class TrakitHomePage extends StatefulWidget {
  final HiveService hiveService;

  const TrakitHomePage({super.key, required this.hiveService});

  @override
  State<TrakitHomePage> createState() => _TrakitHomePageState();
}

class _TrakitHomePageState extends State<TrakitHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white.withAlpha(245),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white.withAlpha(245),
        title: HomeAppBar(),
      ),
      body: Column(children: [
        SizedBox(
          height: 30,
        ),
        Expanded(
          child: ListView.builder(
              itemCount: widget.hiveService.getNotes().length,
              itemBuilder: (context, item) {
                return InkWell(
                  onTap: () async {
                    var result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => NotePage(
                                  hiveService: widget.hiveService,
                                  heading: widget.hiveService
                                      .getNotes()[item]
                                      .noteHeading,
                                  body: widget.hiveService
                                      .getNotes()[item]
                                      .noteBody,
                                  indxVal: item,
                                )));
                    if (result == "Refresh") {
                      widget.hiveService.getNotes();
                       setState(() {});
                    }
                  },
                  child: CardWidget(
                    hiveService: widget.hiveService,
                    itemIndex: item,
                  ),
                );
              }),
        ),
              Text("${widget.hiveService.getNotes().length.toString()} Notes found in the list",
              style: TextStyle(color: Colors.grey, fontSize: 10),),
        SizedBox(
          height: 70,
        ),
      ]),
      floatingActionButton: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: const Color.fromARGB(255, 105, 122, 131),
              shape: CircleBorder()),
          child: IconButton(
              onPressed: () async {
                var result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => NotePage(
                            hiveService: widget.hiveService,
                            heading: '',
                            body: '',
                            indxVal: -1)));
                if (result == "Refresh") {
                  widget.hiveService.getNotes();
                  setState(() {});
                }
              },
              icon: Icon(
                Icons.add,
                size: 35,
              ))),
    );
  }
}

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            "Notes",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                elevation: 0,
                shape: CircleBorder(),
                backgroundColor:
                    const Color.fromARGB(255, 105, 122, 131).withAlpha(90)),
            child: Icon(
              Icons.search_rounded,
              color: Colors.white,
            ))
      ],
    );
  }
}

class CardWidget extends StatelessWidget {
  const CardWidget(
      {super.key, required HiveService hiveService, required int itemIndex})
      : _hiveService = hiveService,
        _itemIndex = itemIndex;
  final HiveService _hiveService;
  final int _itemIndex;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: SizedBox(
        width: double.infinity,
        height: 120,
        child: Card(
          shadowColor: Colors.grey.withAlpha(20),
          color: Colors.white.withAlpha(245),
          elevation: 5,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.only(left: 20, right: 10, top: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _hiveService.getNotes()[_itemIndex].noteHeading,
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                ),
                SizedBox(
                  height: 5,
                ),
                Text(
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  _hiveService.getNotes()[_itemIndex].noteBody,
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
