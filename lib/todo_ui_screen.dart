import 'dart:developer';
import 'package:basic_todo_functionality/database.dart';
import 'package:basic_todo_functionality/todo_model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class TodoAppUI extends StatefulWidget {
  const TodoAppUI({super.key});

  @override
  State createState() => _TodoAppUIState();
}

class _TodoAppUIState extends State {
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController dateController = TextEditingController();

  List<TodoModel> todoCards = [
    // TodoModel(
    //   title: "Flutter",
    //   description: "Dart / OOP / State Management",
    //   date: "24 Aug 2025",
    // ),
    // // TodoModel(
    // //   title: "Java",
    // //   description: "DSA / OOP / State Management",
    // //   date: "24 Aug 2025",
    // // ),
    // // TodoModel(
    // //   title: "Python",
    // //   description: "Dart / OOP / State Management",
    // //   date: "24 Aug 2025",
    // // ),
  ];

  List cardColorsList = [
    Color.fromRGBO(250, 232, 232, 1),
    Color.fromRGBO(232, 237, 250, 1),
    Color.fromRGBO(250, 249, 232, 1),
    Color.fromRGBO(250, 232, 250, 1),
  ];

  @override
  void initState() {
    super.initState();
    getData();
  }

  void clearController() {
    titleController.clear();
    descriptionController.clear();
    dateController.clear();
  }

  void getData() async {
    List<Map> cardList = await TodoDatabse().getTodoItems();
    log("Card List : $cardList");

   todoCards.clear(); 

    for (var element in cardList) {
      todoCards.add(
        TodoModel(
          date: element['date'],
          description: element['description'],
          title: element['title'],
          id: element['id'], 
        ),
      );
    }
    setState(() {});
  }

  void submit(bool doEdit, [TodoModel? obj]) {
    if (titleController.text.isNotEmpty &&
        descriptionController.text.isNotEmpty &&
        dateController.text.isNotEmpty) {

      // Edit
      if (doEdit) {
        obj!.title = titleController.text;
        obj.description = descriptionController.text;
        obj.date = dateController.text;

        Map<String, dynamic> mapObj = {
          'title': obj.title,
          'description': obj.description,
          'date': obj.date,
          'id': obj.id,
        };
        TodoDatabse().updateTodoItem(mapObj);

       // getData(); 

      } else {
        todoCards.add(
          TodoModel(
            title: titleController.text,
            description: descriptionController.text,
            date: dateController.text,
          ),
        );

        Map<String, dynamic> dataMap = {
          'title': titleController.text,
          'description': descriptionController.text,
          'date': dateController.text
        };
        TodoDatabse().insertTodoItem(dataMap);
      }
      clearController();
      
      setState(() {});
    }
    Navigator.of(context).pop();
   
  }



  void showbottmsheet(bool doEdit, [TodoModel? obj]) {

    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Row(
                children: [
                  Text(
                    "Create To-Do-List",
                    style: GoogleFonts.quicksand(
                      fontWeight: FontWeight.w600,
                      fontSize: 22,
                    ),
                  )
                ],
              ),

              SizedBox(height: 10),

              Text(
                "Title",
                style: GoogleFonts.quicksand(
                  fontWeight: FontWeight.w400,
                  fontSize: 11,
                  color: Color.fromRGBO(0, 139, 148, 1),
                ),
              ),

              TextField(
                controller: titleController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    
                    borderSide: BorderSide(
                      color: Color.fromRGBO(0, 139, 148, 1),
                      
                    ),
                  ),
                ),
              ),

              SizedBox(height: 10),

              Text(
                "Description",
                style: GoogleFonts.quicksand(
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                  color: Color.fromRGBO(0, 139, 148, 1),
                ),
              ),

              TextField(
                controller: descriptionController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(
                      color: Color.fromRGBO(0, 139, 148, 1),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 10),

              Text(
                "Date",
                style: GoogleFonts.quicksand(
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                  color: Color.fromRGBO(0, 139, 148, 1),
                ),
              ),

              TextField(
                controller: dateController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(
                      color: Color.fromRGBO(0, 139, 148, 1),
                    ),
                  ),
                  suffixIcon: Icon(Icons.calendar_view_month_outlined),
                ),

                onTap: () async {
                  DateTime? pickDate = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2023),
                    lastDate: DateTime(2026),
                  );

                  if (pickDate != null) {
                   
                    dateController.text = DateFormat.yMMMd().format(pickDate);
                  }
                },
              ),

              SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  ElevatedButton(

                    onPressed: () {
                      if (doEdit) {
                        submit(doEdit, obj);
                      } else {
                        submit(doEdit);
                      }
                      setState(() {});
                    },
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(
                        Color.fromRGBO(0, 139, 148, 1),
                      ),
                    ),
                    child: Text(
                      "Submit",
                      style: GoogleFonts.inter(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Color.fromRGBO(255, 255, 255, 1),
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    log("In BUILD");

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(2, 167, 177, 1),
        title: Text(
          "To-do-List",
          style: GoogleFonts.quicksand(
            fontWeight: FontWeight.w700,
            fontSize: 26,
            color: Color.fromRGBO(255, 255, 255, 1),
          ),
        ),
      ),

      body: ListView.builder(
        itemCount: todoCards.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Container(
              decoration: BoxDecoration(
                color: cardColorsList[index % cardColorsList.length],
                borderRadius: BorderRadius.circular(20),
              ),

              child: Column(
                children: [
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left:10,top: 10),
                        child: Container(
                          height: 70,
                          width: 70,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                          ),
                          child: Image.asset(
                            "assets/todo_logo1.png",
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          children: [

                            Text(todoCards[index].title,
                            style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            
                            Text(todoCards[index].description),
                          ],
                        ),
                      )
                    ],
                  ),

                  Padding(
                    padding: EdgeInsets.all(10),
                    child: Row(
                      children: [
                        Text(todoCards[index].date),
                        Spacer(),
                        GestureDetector(
                          onTap: () {
                            titleController.text =
                                todoCards[index].title;
                            descriptionController.text =
                                todoCards[index].description;
                            dateController.text =
                                todoCards[index].date;

                            showbottmsheet(true, todoCards[index]);
                            setState(() {});
                          },
                          child: Icon(Icons.edit_outlined),
                        ),
                        SizedBox(width: 10),
                        
                        GestureDetector(
                          onTap: () {
                            TodoDatabse().deleteTodoItme(

                            todoCards[index].id); 
                            todoCards.removeAt(index); 
                            setState(() {});
                          },

                          child: Icon(Icons.delete_outline_rounded),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          clearController();
          showbottmsheet(false);
        },
        backgroundColor: Color.fromRGBO(0, 139, 148, 1),
        child: Icon(Icons.add),
      ),
    );
  }
}
