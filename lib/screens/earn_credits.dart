import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: EarnCreditsScreen(),
  ));
}

class EarnCreditsScreen extends StatefulWidget {
  const EarnCreditsScreen({super.key});

  @override
  State<EarnCreditsScreen> createState() => _EarnCreditsScreenState();
}

class _EarnCreditsScreenState extends State<EarnCreditsScreen> {
  final Color bgColor = const Color(0xFF121212);
  final Color cardColor = const Color(0xFF1E1E24);
  final Color primaryGreen = const Color(0xFF29A879);
  final Color textLight = const Color(0xFFFFFFFF);
  final Color textGrey = const Color(0xFFA0A0A0);

  String selectedCategory = 'All';

  final List<String> categories = ['All', 'Academic', 'Campus', 'Community'];

  final List<Map<String, dynamic>> tasks = [
    {
      'title': 'Peer Review: Data Structures',
      'description':
          'Review and grade 10 practice assignments for junior CS students.',
      'category': 'Academic',
      'credits': 50,
      'time': '1 hr',
      'icon': Icons.code
    },
    {
      'title': 'Event Logistics Support',
      'description':
          'Help set up chairs and audio equipment for the guest lecture.',
      'category': 'Campus',
      'credits': 120,
      'time': '2 hrs',
      'icon': Icons.event_seat
    },
    {
      'title': 'Library Archiving',
      'description':
          'Assist the head librarian in cataloging new incoming books.',
      'category': 'Campus',
      'credits': 80,
      'time': '1.5 hrs',
      'icon': Icons.local_library
    },
    {
      'title': 'Math Tutoring',
      'description':
          'Provide a 1-on-1 tutoring session for high school exam prep.',
      'category': 'Community',
      'credits': 150,
      'time': '2 hrs',
      'icon': Icons.calculate
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () {
            // Navigator.pop(context);
          },
        ),
        title: const Text(
          'Earn Credits',
          style: TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildBalanceHeader(),
          _buildCategoryFilters(),
          Expanded(
            child: _buildTaskList(),
          ),
        ],
      ),
    );
  }

  Widget _buildBalanceHeader() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [cardColor, primaryGreen.withOpacity(0.1)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: primaryGreen.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Current Balance',
                    style: TextStyle(color: textGrey, fontSize: 14)),
                const SizedBox(height: 4),
                Text(
                  '240 Credits',
                  style: TextStyle(
                      color: textLight,
                      fontSize: 28,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: primaryGreen.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.account_balance_wallet,
                  color: primaryGreen, size: 32),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryFilters() {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = selectedCategory == category;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: ChoiceChip(
              label: Text(category),
              selected: isSelected,
              onSelected: (selected) {
                if (selected) {
                  setState(() {
                    selectedCategory = category;
                  });
                }
              },
              backgroundColor: cardColor,
              selectedColor: primaryGreen,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : textGrey,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(
                    color: isSelected ? primaryGreen : Colors.transparent),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTaskList() {
    // Filter tasks based on selected category
    final filteredTasks = selectedCategory == 'All'
        ? tasks
        : tasks.where((task) => task['category'] == selectedCategory).toList();

    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: filteredTasks.length,
      itemBuilder: (context, index) {
        final task = filteredTasks[index];
        return _buildTaskCard(task);
      },
    );
  }

  Widget _buildTaskCard(Map<String, dynamic> task) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(task['icon'], color: primaryGreen, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      task['title'],
                      style: TextStyle(
                          color: textLight,
                          fontSize: 16,
                          fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      task['category'],
                      style: TextStyle(
                          color: primaryGreen,
                          fontSize: 12,
                          fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: primaryGreen.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: primaryGreen.withOpacity(0.5)),
                ),
                child: Row(
                  children: [
                    Icon(Icons.toll, color: primaryGreen, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      '${task['credits']}',
                      style: TextStyle(
                          color: primaryGreen, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            task['description'],
            style: TextStyle(color: textGrey, fontSize: 13, height: 1.4),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.schedule, color: textGrey, size: 16),
                  const SizedBox(width: 4),
                  Text(
                    task['time'],
                    style: TextStyle(color: textGrey, fontSize: 13),
                  ),
                ],
              ),
              SizedBox(
                height: 36,
                child: ElevatedButton(
                  onPressed: () {
                    // Logic to accept task
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryGreen,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('Accept Task',
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.w600)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
