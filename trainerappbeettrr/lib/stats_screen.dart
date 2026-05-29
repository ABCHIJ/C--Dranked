import 'package:flutter/material.dart';
import 'dart:math';

class StatsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(Icons.arrow_back_ios, size: 20, color: Colors.grey[700]),
                  Text(
                    'Olivien Trainor, 26 Years',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  Icon(Icons.arrow_forward_ios,
                      size: 20, color: Colors.grey[700]),
                ],
              ),

              SizedBox(height: 40),

              // Time Display
              Center(
                child: Column(
                  children: [
                    Text(
                      '21:32',
                      style: TextStyle(
                        fontSize: 56,
                        fontWeight: FontWeight.w300,
                        color: Colors.black,
                        letterSpacing: -2,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Gym Session This day, at Morning',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 40),

              // Circular Progress Indicators
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  CircularProgressWidget(
                    value: 0.8,
                    color: Colors.orange[400]!,
                    size: 55,
                    label: '80%',
                  ),
                  CircularProgressWidget(
                    value: 0.6,
                    color: Colors.blue[400]!,
                    size: 55,
                    label: '60%',
                  ),
                  CircularProgressWidget(
                    value: 0.9,
                    color: Colors.green[400]!,
                    size: 55,
                    label: '90%',
                  ),
                  CircularProgressWidget(
                    value: 0.7,
                    color: Colors.purple[400]!,
                    size: 55,
                    label: '70%',
                  ),
                  CircularProgressWidget(
                    value: 0.5,
                    color: Colors.red[400]!,
                    size: 55,
                    label: '50%',
                  ),
                ],
              ),

              SizedBox(height: 40),

              // Health Tracker Section
              Text(
                'HEALTH TRACKER',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                  color: Colors.black,
                ),
              ),

              SizedBox(height: 4),

              Text(
                'Heart Rate',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),

              SizedBox(height: 20),

              // Chart
              Container(
                height: 140,
                width: double.infinity,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.08),
                      spreadRadius: 0,
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: CustomPaint(
                  painter: HeartRateChartPainter(),
                  size: Size.infinite,
                ),
              ),

              SizedBox(height: 30),

              // Progress Section
              Row(
                children: [
                  Text(
                    '2 MILES TO GO',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                      color: Colors.black,
                    ),
                  ),
                  Spacer(),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'LIVE',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 30),

              // Action Icons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ActionIcon(icon: Icons.settings_outlined),
                  ActionIcon(icon: Icons.refresh_outlined),
                  ActionIcon(icon: Icons.access_time_outlined),
                  ActionIcon(icon: Icons.folder_outlined),
                  ActionIcon(icon: Icons.trending_up_outlined),
                ],
              ),

              Spacer(),

              // Bottom Stats
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.08),
                      spreadRadius: 0,
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    StatRow(
                      title: 'Best Workout Sessions in 5 Minutes',
                      subtitle: 'Today\'s Workout Session',
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: Divider(color: Colors.grey[200], thickness: 1),
                    ),
                    StatRow(
                      title: 'Pending Heart Losing',
                      subtitle: 'by Start doing Some other Workout',
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: Divider(color: Colors.grey[200], thickness: 1),
                    ),
                    StatRow(
                      title: 'For more going workout',
                      subtitle: 'Continue with current routine',
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class CircularProgressWidget extends StatelessWidget {
  final double value;
  final Color color;
  final double size;
  final String label;

  CircularProgressWidget({
    required this.value,
    required this.color,
    required this.size,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        children: [
          // Background circle
          SizedBox(
            width: size,
            height: size,
            child: CircularProgressIndicator(
              value: 1.0,
              strokeWidth: 4,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.grey[200]!),
            ),
          ),
          // Progress circle
          SizedBox(
            width: size,
            height: size,
            child: CircularProgressIndicator(
              value: value,
              strokeWidth: 4,
              valueColor: AlwaysStoppedAnimation<Color>(color),
              strokeCap: StrokeCap.round,
            ),
          ),
          // Center label
          Center(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ActionIcon extends StatelessWidget {
  final IconData icon;

  ActionIcon({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 0,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Icon(
        icon,
        color: Colors.grey[600],
        size: 22,
      ),
    );
  }
}

class StatRow extends StatelessWidget {
  final String title;
  final String subtitle;

  StatRow({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.access_time_outlined,
              color: Colors.grey[600],
              size: 16,
            ),
          ),
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                if (subtitle.isNotEmpty) SizedBox(height: 2),
                if (subtitle.isNotEmpty)
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class HeartRateChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint linePaint = Paint()
      ..color = Colors.blue[400]!
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    Paint gradientPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.blue[400]!.withOpacity(0.3),
          Colors.blue[400]!.withOpacity(0.05),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    Path linePath = Path();
    Path gradientPath = Path();

    // Generate heart rate like data points
    List<Offset> points = [];
    double segmentWidth = size.width / 50;

    for (int i = 0; i <= 50; i++) {
      double x = i * segmentWidth;
      double baseY = size.height * 0.6;

      // Create heart rate pattern
      double heartBeat = sin(i * 0.5) * 15;
      double noise = (Random().nextDouble() - 0.5) * 8;
      double trend = sin(i * 0.1) * 20;

      double y = baseY + heartBeat + noise + trend;
      y = y.clamp(size.height * 0.2, size.height * 0.8);

      points.add(Offset(x, y));
    }

    // Create smooth line path
    if (points.isNotEmpty) {
      linePath.moveTo(points[0].dx, points[0].dy);
      gradientPath.moveTo(points[0].dx, points[0].dy);

      for (int i = 1; i < points.length; i++) {
        linePath.lineTo(points[i].dx, points[i].dy);
        gradientPath.lineTo(points[i].dx, points[i].dy);
      }

      // Complete gradient path
      gradientPath.lineTo(size.width, size.height);
      gradientPath.lineTo(0, size.height);
      gradientPath.close();
    }

    // Draw gradient fill
    canvas.drawPath(gradientPath, gradientPaint);

    // Draw line
    canvas.drawPath(linePath, linePaint);

    // Draw data points
    Paint pointPaint = Paint()
      ..color = Colors.blue[400]!
      ..style = PaintingStyle.fill;

    for (int i = 0; i < points.length; i += 8) {
      canvas.drawCircle(points[i], 2, pointPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
