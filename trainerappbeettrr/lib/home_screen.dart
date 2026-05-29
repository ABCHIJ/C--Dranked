import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Define text styles
    const TextStyle headerStyle = TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.bold,
      color: Colors.black,
    );
    const TextStyle sectionTitleStyle = TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.bold,
      color: Colors.black,
    );
    const TextStyle cardTitleStyle = TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.bold,
      color: Colors.black,
    );
    const TextStyle cardSubtitleStyle = TextStyle(
      fontSize: 14,
      color: Colors.grey,
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        // SingleChildScrollView prevents vertical overflow on smaller screens.
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Hello,',
                            style: TextStyle(fontSize: 16, color: Colors.grey)),
                        Text('Name', style: headerStyle),
                      ],
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.notifications_none, size: 28),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Search Bar
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const TextField(
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      icon: Icon(Icons.search, color: Colors.grey),
                      hintText: 'Search',
                      hintStyle: TextStyle(color: Colors.grey),
                    ),
                  ),
                ),
                const SizedBox(height: 25),

                // Daily Task Section
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Daily Task', style: sectionTitleStyle),
                    TextButton(
                      onPressed: () {},
                      child: const Text('See All',
                          style: TextStyle(color: Colors.blue)),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                Container(
                  padding: const EdgeInsets.all(20.0),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F1FF), // Light blue
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.check_circle,
                          color: Colors.blue, size: 40),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Project Research',
                                style: cardTitleStyle),
                            const SizedBox(height: 5),
                            const Text('Discuss with the team',
                                style: cardSubtitleStyle),
                          ],
                        ),
                      ),
                      const Icon(Icons.more_vert, color: Colors.grey),
                    ],
                  ),
                ),

                // In Progress Section
                const SizedBox(height: 25),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('In Progress', style: sectionTitleStyle),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.more_horiz, color: Colors.grey),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildInProgressCard(
                        'Mobile App Design',
                        'UI/UX Design',
                        0.7,
                        const Color(0xFFFFE0B2), // Light orange
                        Icons.phone_iphone,
                        cardTitleStyle,
                        cardSubtitleStyle,
                      ),
                      const SizedBox(width: 15),
                      _buildInProgressCard(
                        'Web Development',
                        'Front-end',
                        0.4,
                        const Color(0xFFC8E6C9), // Light green
                        Icons.web,
                        cardTitleStyle,
                        cardSubtitleStyle,
                      ),
                    ],
                  ),
                ),

                // Task Groups Section
                const SizedBox(height: 25),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Task Groups', style: sectionTitleStyle),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.more_horiz, color: Colors.grey),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                Column(
                  children: [
                    _buildTaskGroupCard(
                      Icons.work_outline,
                      Colors.orange,
                      'Office Project',
                      '25 Tasks',
                      0.8,
                      cardTitleStyle,
                      cardSubtitleStyle,
                    ),
                    const SizedBox(height: 15),
                    _buildTaskGroupCard(
                      Icons.person_outline,
                      Colors.blue,
                      'Personal Project',
                      '15 Tasks',
                      0.5,
                      cardTitleStyle,
                      cardSubtitleStyle,
                    ),
                    const SizedBox(height: 15),
                    _buildTaskGroupCard(
                      Icons.shopping_bag_outlined,
                      Colors.pink,
                      'Daily Grocery',
                      '5 Tasks',
                      0.2,
                      cardTitleStyle,
                      cardSubtitleStyle,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInProgressCard(
      String title,
      String subtitle,
      double progress,
      Color color,
      IconData icon,
      TextStyle titleStyle,
      TextStyle subtitleStyle) {
    return Container(
      width: 250,
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: Colors.black),
              ),
              const Icon(Icons.more_vert, color: Colors.black54),
            ],
          ),
          const SizedBox(height: 20),
          Text(title, style: titleStyle),
          const SizedBox(height: 5),
          Text(subtitle, style: subtitleStyle),
          const SizedBox(height: 20),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.white.withOpacity(0.5),
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.black),
          ),
        ],
      ),
    );
  }

  Widget _buildTaskGroupCard(
      IconData icon,
      Color iconColor,
      String title,
      String subtitle,
      double progress,
      TextStyle titleStyle,
      TextStyle subtitleStyle) {
    return Container(
      padding: const EdgeInsets.all(15.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(icon, color: iconColor),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: titleStyle),
                const SizedBox(height: 5),
                Text(subtitle, style: subtitleStyle),
              ],
            ),
          ),
          const SizedBox(width: 15),
          Stack(
            alignment: Alignment.center,
            children: [
              CircularProgressIndicator(
                value: progress,
                backgroundColor: Colors.grey[200],
                valueColor: AlwaysStoppedAnimation<Color>(iconColor),
              ),
              Text('${(progress * 100).toInt()}%',
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: iconColor)),
            ],
          ),
        ],
      ),
    );
  }
}
