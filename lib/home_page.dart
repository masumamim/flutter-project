import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("EduPulse"),
        centerTitle: true,
        backgroundColor: Colors.indigo,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),

        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 👋 Welcome
              const Text(
                "Hello, Student 👋",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              const Text(
                "Ready to study smarter today?",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),

              const SizedBox(height: 20),

              // 📊 Progress Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.indigo,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Today's Progress",
                      style: TextStyle(color: Colors.white70),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "3 / 6 Hours",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // 📚 Classes
              const Text(
                "📚 Today's Classes",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              Card(
                child: ListTile(
                  leading: const Icon(Icons.science, color: Colors.blue),
                  title: const Text("Physics"),
                  subtitle: const Text("10:00 AM"),
                ),
              ),

              Card(
                child: ListTile(
                  leading: const Icon(Icons.calculate, color: Colors.green),
                  title: const Text("Math"),
                  subtitle: const Text("1:00 PM"),
                ),
              ),

              const SizedBox(height: 20),

              // 🔥 Streak
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.orange.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.local_fire_department,
                      color: Colors.orange,
                      size: 30,
                    ),
                    SizedBox(width: 10),
                    Text(
                      "Study Streak: 5 Days 🔥",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ⚡ QUICK ACTIONS
              const Text(
                "⚡ Quick Actions",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  // ➕ Add Task
                  _buildAction(
                    context,
                    Icons.add_task,
                    "Add Task",
                    Colors.indigo,
                    "Add Task Page",
                  ),

                  // ⏱ Timer
                  _buildAction(
                    context,
                    Icons.timer,
                    "Timer",
                    Colors.green,
                    "Timer Page",
                  ),

                  // 📅 Routine
                  _buildAction(
                    context,
                    Icons.schedule,
                    "Routine",
                    Colors.orange,
                    "Routine Page",
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🔥 Reusable button widget
  Widget _buildAction(
    BuildContext context,
    IconData icon,
    String label,
    Color color,
    String pageName,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PlaceholderPage(title: pageName),
          ),
        );
      },
      child: Column(
        children: [
          CircleAvatar(
            backgroundColor: color,
            child: Icon(icon, color: Colors.white),
          ),
          const SizedBox(height: 5),
          Text(label),
        ],
      ),
    );
  }
}

// 📌 Temporary page (navigation test)
class PlaceholderPage extends StatelessWidget {
  final String title;

  const PlaceholderPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), backgroundColor: Colors.indigo),
      body: Center(
        child: Text(
          "$title Coming Soon 🚀",
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
