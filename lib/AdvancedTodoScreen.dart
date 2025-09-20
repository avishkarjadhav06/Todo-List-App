// ignore: file_names
import 'dart:developer';

import 'package:advanced_todo_app/AdvanceTodoModel.dart';
import 'package:advanced_todo_app/Database.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class AdvancedTodoUI extends StatefulWidget {
  const AdvancedTodoUI({super.key});

  @override
  State<AdvancedTodoUI> createState() => _AdvancedTodoUI();
}

class _AdvancedTodoUI extends State<AdvancedTodoUI> {
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController dateController = TextEditingController();

  List<AdvancedTodoModel> todoList = [];

  void clearController() {
    titleController.clear();
    descriptionController.clear();
    dateController.clear();
  }

  void submit(bool doEdit, [AdvancedTodoModel? obj]) {
    if (titleController.text.isNotEmpty &&
        dateController.text.isNotEmpty &&
        descriptionController.text.isNotEmpty) {
      if (doEdit) {
        obj!.title = titleController.text;
        obj.description = descriptionController.text;
        obj.date = dateController.text;

        Map<String, dynamic> mapobj = {
          'title': obj.title,
          'description': obj.description,
          'date': obj.date,
          'id': obj.id,
        };
        TodoDatabase().updateTodoData(mapobj);
      } else {
        todoList.add(
          AdvancedTodoModel(
            title: titleController.text,
            date: dateController.text,
            description: descriptionController.text,
          ),
        );
        Map<String, dynamic> objj = {
          'title': titleController.text,
          'description': descriptionController.text,
          'date': dateController.text,
        };
        TodoDatabase().insertTodoData(objj);
      }
      setState(() {});
      clearController();
      Navigator.of(context).pop();
    }
  }

  @override
  void initState() {
    super.initState();
    getData();
  }

  void getData() async {
    List<Map> cardData = await TodoDatabase().getTodoData();
    for (var element in cardData) {
      todoList.add(
        AdvancedTodoModel(
          title: element['title'],
          date: element['date'],
          description: element['description'],
          id: element['id'],
        ),
      );
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    //log("height: ${MediaQuery.of(context).size.height}");
    return Scaffold(
      body: Container(
        width: MediaQuery.of(context).size.width,

        height: MediaQuery.of(context).size.height,

        decoration: BoxDecoration(color: Color.fromRGBO(111, 81, 255, 1.0)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 45, left: 30),
              child: Text(
                "Good morning",
                style: GoogleFonts.quicksand(
                  fontWeight: FontWeight.w400,
                  fontSize: 25,
                  color: Color.fromRGBO(255, 255, 255, 1.0),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 2, left: 30),
              child: Text(
                "Pathum",
                style: GoogleFonts.quicksand(
                  fontWeight: FontWeight.w600,
                  fontSize: 30,
                  color: Color.fromRGBO(255, 255, 255, 1.0),
                ),
              ),
            ),
            SizedBox(height: 60),
            Expanded(
              child: Container(
                //height: MediaQuery.of(context).size.height * 0.795,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  ),
                  color: Color.fromRGBO(217, 217, 217, 1.0),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,

                  children: [
                    Padding(
                      padding: const EdgeInsets.all(17.0),
                      child: Text(
                        "CREATE TO DO LIST",
                        style: GoogleFonts.quicksand(
                          fontWeight: FontWeight.w500,
                          fontSize: 20,
                          color: Color.fromRGBO(0, 0, 0, 1.0),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(40),
                            topRight: Radius.circular(40),
                          ),
                          color: Color.fromRGBO(255, 255, 255, 0.899),
                        ),
                        child: ListView.builder(
                          itemCount: todoList.length,
                          itemBuilder: (context, index) {
                            return taskCard(index);
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color.fromRGBO(111, 81, 255, 1.0),
        onPressed: () {
          showBottomsheet(false);
        },
        child: Icon(Icons.add, size: 40, color: Colors.white),
      ),
    );
  }

  taskCard(int cardindex) {
    return Container(
      margin: EdgeInsets.only(bottom: 20),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Color.fromRGBO(255, 255, 255, 1),
        boxShadow: [
          BoxShadow(
            blurRadius: 10,
            spreadRadius: 0,
            color: Color.fromRGBO(0, 0, 0, 0.36),
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            height: 60,
            width: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(30)),
              color: Color.fromRGBO(217, 217, 217, 1.0),
            ),
            child: Icon(Icons.image_outlined, size: 40),
          ),
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  todoList[cardindex].title,
                  style: GoogleFonts.quicksand(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  todoList[cardindex].description,
                  style: GoogleFonts.quicksand(
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    color: Color.fromRGBO(0, 0, 0, 0.7),
                  ),
                ),
                SizedBox(height: 5),
                Row(
                  children: [
                    Text(
                      todoList[cardindex].date,
                      style: GoogleFonts.quicksand(
                        fontWeight: FontWeight.w500,
                        fontSize: 12,
                        color: Colors.black,
                      ),
                    ),
                    Spacer(),
                    GestureDetector(
                      onTap: () {
                        titleController.text = todoList[cardindex].title;
                        descriptionController.text =
                            todoList[cardindex].description;
                        dateController.text = todoList[cardindex].date;

                        showBottomsheet(true, todoList[cardindex]);
                      },
                      child: Container(
                        height: 32,
                        width: 32,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: Color.fromRGBO(111, 81, 255, 1.0),
                        ),
                        child: Icon(
                          Icons.edit_outlined,
                          color: Color.fromRGBO(255, 255, 255, 1),
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    GestureDetector(
                      onTap: () {
                        int id = todoList[cardindex].id;
                        todoList.removeAt(cardindex);
                        TodoDatabase().deleteTodoData(id);
                        setState(() {});
                      },
                      child: Container(
                        height: 32,
                        width: 32,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: Color.fromRGBO(111, 81, 255, 1.0),
                        ),
                        child: Icon(
                          Icons.delete_outlined,
                          color: Color.fromRGBO(255, 255, 255, 1),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  showBottomsheet(bool doEdit, [AdvancedTodoModel? obj]) {
    return showModalBottomSheet(
      context: context,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,

            children: [
              Center(
                child: Text(
                  "Create To-Do",
                  style: GoogleFonts.quicksand(
                    fontSize: 25,
                    fontWeight: FontWeight.w600,
                    color: Color.fromRGBO(0, 0, 0, 1),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Text(
                "Title",
                style: GoogleFonts.quicksand(
                  fontWeight: FontWeight.w400,
                  fontSize: 15,
                  color: Color.fromRGBO(89, 57, 241, 1.0),
                ),
              ),
              TextField(
                controller: titleController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                    borderSide: BorderSide(
                      color: Color.fromRGBO(89, 57, 241, 1.0),
                    ),
                  ),
                  hint: Text("Enter Title"),
                ),
              ),
              SizedBox(height: 10),
              Text(
                "Description",
                style: GoogleFonts.quicksand(
                  fontWeight: FontWeight.w400,
                  fontSize: 15,
                  color: Color.fromRGBO(89, 57, 241, 1.0),
                ),
              ),
              TextField(
                controller: descriptionController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                    borderSide: BorderSide(
                      color: Color.fromRGBO(89, 57, 241, 1.0),
                    ),
                  ),
                  hint: Text("Enter Description"),
                ),
              ),
              SizedBox(height: 10),
              Text(
                "Date",
                style: GoogleFonts.quicksand(
                  fontWeight: FontWeight.w400,
                  fontSize: 15,
                  color: Color.fromRGBO(89, 57, 241, 1.0),
                ),
              ),
              TextField(
                onTap: () async {
                  DateTime? datePicker = await showDatePicker(
                    context: context,
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2026),
                  );

                  dateController.text = DateFormat.yMMMd().format(datePicker!);
                },
                controller: dateController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                    borderSide: BorderSide(
                      color: Color.fromRGBO(89, 57, 241, 1.0),
                    ),
                  ),

                  hint: Text("Select Date"),
                ),
              ),
              SizedBox(height: 15),
              Center(
                child: SizedBox(
                  height: 50,
                  width: 300,

                  child: ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(
                        Color.fromRGBO(89, 57, 241, 1),
                      ),
                    ),

                    onPressed: () {
                      if (doEdit) {
                        submit(true, obj);
                      } else {
                        submit(false);
                      }
                    },
                    child: Text(
                      "Submit",
                      style: GoogleFonts.quicksand(
                        fontWeight: FontWeight.bold,
                        fontSize: 30,
                        color: Color.fromRGBO(255, 255, 255, 1.0),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
