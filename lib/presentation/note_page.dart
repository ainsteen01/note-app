import 'package:flutter/material.dart';
import 'package:track_it/services/hive_services.dart';
import 'package:fluttertoast/fluttertoast.dart';

class NotePage extends StatefulWidget {
  final HiveService hiveService;
  final String heading;
  final String body;
  final int indxVal;

  const NotePage(
      {super.key,
      required this.hiveService,
      required this.heading,
      required this.body,
      required this.indxVal});

  @override
  State<NotePage> createState() => _NotePageState();
}

class _NotePageState extends State<NotePage> {
  final TextEditingController _contentBodyController = TextEditingController();
  final TextEditingController _headingController = TextEditingController();
  String? headingValue;
  String? bodyValue;

  @override
  void initState() {
    _headingController.text = widget.heading;
    _contentBodyController.text = widget.body;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white.withAlpha(245),
      appBar: AppBar(
        elevation: 0,
        shadowColor: Colors.white,
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white.withAlpha(245),
        title: NoteBarTitile(
          hiveService: widget.hiveService,
          headingController: _headingController,
          body: _contentBodyController,
          indxVal: widget.indxVal.toInt(),
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Spacer(flex: 1),
          Padding(
            padding: const EdgeInsets.only(left: 30, bottom: 10),
            child: Text("Title part", style: TextStyle(color: Colors.grey)),
          ),
          NoteHeadBody(
            headingController: _headingController,
          ),
          NoteBody(contentBodyController: _contentBodyController),
          Spacer(flex: 2),
        ],
      ),
    );
  }
}

class NoteBody extends StatelessWidget {
  const NoteBody({
    super.key,
    required TextEditingController contentBodyController,
  }) : _contentBodyController = contentBodyController;

  final TextEditingController _contentBodyController;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: SizedBox(
        width: double.infinity,
        height: 300,
        child: Card(
          elevation: 4,
          shadowColor: Colors.grey.withAlpha(10),
          color: Colors.white.withAlpha(245),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              maxLines: null,
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: "Enter the content description here .....",
              ),
              controller: _contentBodyController,
            ),
          ),
        ),
      ),
    );
  }
}

class NoteHeadBody extends StatelessWidget {
  const NoteHeadBody({
    super.key,
    required final TextEditingController headingController,
  }) : _headingController = headingController;
  final TextEditingController _headingController;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20),
      child: SizedBox(
        width: double.infinity,
        height: 100,
        child: Card(
          elevation: 3,
          shadowColor: Colors.grey.withAlpha(10),
          color: Colors.white.withAlpha(245),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Center(
            child: TextField(
              textAlign: TextAlign.center,
              controller: _headingController,
              onChanged: (value) {},
              style:
                  TextStyle(fontWeight: FontWeight.w700, color: Colors.black),
              decoration: InputDecoration(
                hint: Text(
                  textAlign: TextAlign.center,
                  "Provide a text heading",
                  style: TextStyle(color: Colors.grey),
                ),
                border: InputBorder.none,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class NoteBarTitile extends StatelessWidget {
  const NoteBarTitile(
      {super.key,
      required HiveService hiveService,
      required TextEditingController headingController,
      required TextEditingController body,
      required int indxVal})
      : _hiveService = hiveService,
        _headingController = headingController,
        _body = body,
        _indxVal = indxVal;
  final int _indxVal;
  final HiveService _hiveService;
  final TextEditingController _headingController;
  final TextEditingController _body;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(Icons.arrow_back_ios_new)),
        SizedBox(width: 10),
        Text("Notes"),
        Spacer(flex: 1),
        _indxVal != -1
            ? InkWell(
                onTap: () {
                  if (_indxVal != -1) {
                    _hiveService.deleteNote(_indxVal);
                    Navigator.pop(context, "Refresh");
                  }
                },
                child: Icon(Icons.delete_outline_rounded))
            : SizedBox(),
        SizedBox(width: 10),
        InkWell(
            onTap: () {
              if (_indxVal == -1) {
                if (_headingController.text.isNotEmpty &&
                    _body.text.isNotEmpty) {
                  _hiveService.addNote(_headingController.text, _body.text);
                  _headingController.clear();
                  _body.clear();
                  Navigator.pop(context, "Refresh");
                } else {
                  Fluttertoast.showToast(
                      msg: "Pleas fill both fields",
                      toastLength: Toast.LENGTH_SHORT,
                      gravity: ToastGravity.BOTTOM,
                      backgroundColor: Colors.red,
                      textColor: Colors.white);
                }
              } else {
                if (_headingController.text.isNotEmpty &&
                    _body.text.isNotEmpty) {
                  _hiveService.updateNotes(
                      _indxVal, _headingController.text, _body.text);
                  _headingController.clear();
                  _body.clear();
                  Navigator.pop(context, "Refresh");
                } else {
                  Fluttertoast.showToast(
                      msg: "Please fill both fields",
                      toastLength: Toast.LENGTH_SHORT,
                      gravity: ToastGravity.BOTTOM,
                      backgroundColor: Colors.red,
                      textColor: Colors.white);
                }
              }
            },
            child: Icon(
              Icons.check,
              size: 35,
            ))
      ],
    );
  }
}
