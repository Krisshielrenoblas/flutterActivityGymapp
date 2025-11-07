import 'package:flutter/material.dart';

void main() {
  runApp(GymApp());
}

class GymApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gym Classes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: GymClassList(),
    );
  }
}

class GymClassList extends StatelessWidget {
  final List<Map<String, String>> classes = [
    {'class': 'Yoga', 'schedule': 'Monday – 8:00 AM'},
    {'class': 'Zumba', 'schedule': 'Wednesday – 6:00 PM'},
    {'class': 'Pilates', 'schedule': 'Friday – 7:00 AM'},
    {'class': 'Spin Class', 'schedule': 'Saturday – 9:00 AM'},
  ];

  // Function to show message (snackbar)
  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  // Function to handle booking
  void _bookClass(BuildContext context, String className) {
    _showSnackBar(context, 'You booked $className class!');
  }

  // Function to handle class selection
  void _selectClass(BuildContext context, String className, String schedule) {
    _showSnackBar(context, 'You selected $className – ${schedule.replaceAll('–', 'at')}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Weekly Fitness Classes')),
      body: ListView.builder(
        itemCount: classes.length,
        itemBuilder: (context, index) {
          final className = classes[index]['class']!;
          final schedule = classes[index]['schedule']!;

          return ListTile(
            leading: Icon(Icons.fitness_center, color: Colors.blue),
            title: Text(className, style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(schedule),
            // Tap on the tile → passes function to show details
            onTap: () => _selectClass(context, className, schedule),

            // Custom button that receives a function as parameter
            trailing: CustomButton(
              label: 'Book',
              color: Colors.blue,
              onPressed: () => _bookClass(context, className), // Passing function as parameter
            ),
          );
        },
      ),
    );
  }
}

// ✅ Custom reusable button widget
class CustomButton extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback onPressed; // Function type parameter

  const CustomButton({
    Key? key,
    required this.label,
    required this.color,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed, // Executes the function passed from parent
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Text(label),
    );
  }
}
