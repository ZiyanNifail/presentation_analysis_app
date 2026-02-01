import 'package:flutter/material.dart';
import 'widgets/metric_card.dart';
import 'widgets/start_practice_button.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Determine screen size for responsiveness
    final screenWidth = MediaQuery.of(context).size.width;
    final isWide = screenWidth > 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        centerTitle: false,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Welcome back, Student!',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Track your progress and start a new session.',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 32),

              // Metric Cards Section
              if (isWide)
                Row(
                  children: const [
                    Expanded(
                      child: MetricCard(
                        title: 'Band Score',
                        value: '4.5',
                        icon: Icons.analytics,
                        color: Colors.purple,
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: MetricCard(
                        title: 'Practice Hours',
                        value: '12.5h',
                        icon: Icons.timer,
                        color: Colors.orange,
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: MetricCard(
                        title: 'Total Sessions',
                        value: '8',
                        icon: Icons.history,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                )
              else
                Column(
                  children: const [
                    MetricCard(
                      title: 'Band Score',
                      value: '4.5',
                      icon: Icons.analytics,
                      color: Colors.purple,
                    ),
                    SizedBox(height: 16),
                    MetricCard(
                      title: 'Practice Hours',
                      value: '12.5h',
                      icon: Icons.timer,
                      color: Colors.orange,
                    ),
                    SizedBox(height: 16),
                    MetricCard(
                      title: 'Total Sessions',
                      value: '8',
                      icon: Icons.history,
                      color: Colors.blue,
                    ),
                  ],
                ),

              const Spacer(),

              // Start Button
              StartPracticeButton(
                onPressed: () {
                  // TODO: Navigate to practice session
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Starting new session...')),
                  );
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
