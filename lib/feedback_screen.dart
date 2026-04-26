import 'package:flutter/material.dart';

class FeedbackScreen extends StatefulWidget {
  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  int selectedRating = 4;
  String selectedType = "General";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Icon(Icons.arrow_back, color: Colors.black),
        title: Text("Feedback", style: TextStyle(color: Colors.black)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              "We Value your opinion",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 6),
            Text(
              "Help us improve your fitness journey By sharing your thought",
              style: TextStyle(color: Colors.grey),
            ),

            SizedBox(height: 20),

            Text(
              "How would you rate your experience?",
              style: TextStyle(fontWeight: FontWeight.w500),
            ),

            SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                return IconButton(
                  onPressed: () {
                    setState(() {
                      selectedRating = index + 1;
                    });
                  },
                  icon: Icon(
                    index < selectedRating
                        ? Icons.star
                        : Icons.star_border,
                    color: Colors.amber,
                    size: 32,
                  ),
                );
              }),
            ),

            SizedBox(height: 20),

            Text(
              "What is this about?",
              style: TextStyle(fontWeight: FontWeight.w500),
            ),

            SizedBox(height: 10),

            Row(
              children: [
                choiceChip("General"),
                SizedBox(width: 10),
                choiceChip("Bug Report"),
                SizedBox(width: 10),
                choiceChip("Feature"),
              ],
            ),

            SizedBox(height: 20),

            TextField(
              maxLines: 5,
              decoration: InputDecoration(
                hintText: "Tell us what you think.....",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            SizedBox(height: 15),

            OutlinedButton.icon(
              onPressed: () {},
              icon: Icon(Icons.add),
              label: Text("Add Screenshot"),
              style: OutlinedButton.styleFrom(
                minimumSize: Size(double.infinity, 45),
              ),
            ),

            Spacer(),

            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text("Submit Feedback"),
            ),
          ],
        ),
      ),
    );
  }

  Widget choiceChip(String label) {
    bool isSelected = selectedType == label;

    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      selectedColor: Colors.green,
      onSelected: (val) {
        setState(() {
          selectedType = label;
        });
      },
    );
  }
}