import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'dart:ui' show lerpDouble;
import 'plants_shop_screen.dart';
import 'plant_chat_screen.dart';

class AQIMonitorScreen extends StatefulWidget {
  const AQIMonitorScreen({super.key});

  @override
  State<AQIMonitorScreen> createState() => _AQIMonitorScreenState();
}

class _AQIMonitorScreenState extends State<AQIMonitorScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  // Gas values
  double pm25 = 25.0;
  double co2 = 400.0;
  double co = 1.0;
  double benzene = 0.5;
  double ammonia = 0.3;
  double alcohols = 0.2;
  int aqi = 100;
  double _currentAqi = 100;

  @override
  void initState() {
    super.initState();
    _setupAnimationController();
  }

  void _setupAnimationController() {
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _animation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Custom Header
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Icon(Icons.chevron_left, size: 32),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'SGT University',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Monday, 3 Feb 2025',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        IconButton(
                          icon: Icon(Icons.shopping_cart),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => PlantsShopScreen()),
                            );
                          },
                        ),
                        PopupMenuButton(
                          icon: Icon(Icons.more_vert),
                          itemBuilder: (context) =>
                          [
                            PopupMenuItem(
                              value: 'help',
                              child: Text('Help'),
                            ),
                          ],
                          onSelected: (value) {
                            if (value == 'help') {
                              // Add help functionality
                            }
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Main Content
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    // Speedometer section
                    Container(
                      height: 220,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          AnimatedBuilder(
                            animation: _animation,
                            builder: (context, child) {
                              return CustomPaint(
                                size: Size(220, 220),
                                painter: AQISpeedometerPainter(
                                  _currentAqi,
                                  _animation.value,
                                ),
                              );
                            },
                          ),
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 8,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'AQI',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[600],
                                  ),
                                ),
                                AnimatedBuilder(
                                  animation: _animation,
                                  builder: (context, child) {
                                    return Text(
                                      '${(_currentAqi * _animation.value)
                                          .round()}',
                                      style: const TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    );
                                  },
                                ),
                                Text(
                                  'Average',
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 16),

                    // AQI Category Buttons - Smaller and more compact
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _buildAQICategoryButton(
                            label: 'Good',
                            range: '0-50',
                            color: Colors.green,
                          ),
                          _buildAQICategoryButton(
                            label: 'Moderate',
                            range: '51-100',
                            color: Colors.yellow,
                            textColor: Colors.black,
                          ),
                          _buildAQICategoryButton(
                            label: 'USG',
                            range: '101-150',
                            color: Colors.orange,
                          ),
                          _buildAQICategoryButton(
                            label: 'Unhealthy',
                            range: '151-200',
                            color: Colors.red,
                          ),
                          _buildAQICategoryButton(
                            label: 'V.Unhealthy',
                            range: '201-300',
                            color: Colors.purple,
                          ),
                          _buildAQICategoryButton(
                            label: 'Hazardous',
                            range: '301-500',
                            color: Colors.brown,
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 16),

                    // Gas Values Grid
                    Container(
                      child: Wrap(
                        spacing: 16,
                        runSpacing: 16,
                        children: [
                          _buildPollutantCard('PM2.5', pm25),
                          _buildPollutantCard('CO2', co2),
                          _buildPollutantCard('CO', co),
                          _buildPollutantCard('C6H6', benzene),
                          _buildPollutantCard('NH3', ammonia),
                          _buildPollutantCard('VOCs', alcohols),
                        ],
                      ),
                    ),

                    // Recommended Plants section
                    SizedBox(height: 24),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Color(0xFFB2F2B8), // Light green background
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Recommended Plants',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[600],
                            ),
                          ),
                          SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Spider Plant',
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      'Best for removing CO and formaldehyde',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.grey[700],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) =>
                                        PlantsShopScreen()),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.black,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 8),
                                ),
                                child: Text(
                                  'Shop Now',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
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
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const PlantChatScreen()),
          );
        },
        backgroundColor: Colors.black,
        child: const Icon(Icons.chat, color: Colors.white),
      ),
    );
  }

  Widget _buildPollutantCard(String title, double value) {
    return SizedBox(
      width: (MediaQuery
          .of(context)
          .size
          .width - 64) / 3,
      child: GestureDetector(
        onTap: () => _showPollutantInfo(title, value),
        child: Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: Colors.black,
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                spreadRadius: 1,
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 4),
              value == 0.0
                  ? SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                ),
              )
                  : Text(
                value.toStringAsFixed(1),
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 8),
              Container(
                height: 4,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2),
                  gradient: LinearGradient(
                    colors: [
                      Colors.green,
                      Colors.yellow,
                      Colors.orange,
                      Colors.red,
                      Colors.purple,
                      Colors.brown,
                    ],
                  ),
                ),
              ),
              SizedBox(height: 8),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.info_outline,
                      size: 12,
                      color: Colors.white,
                    ),
                    SizedBox(width: 4),
                    Text(
                      'More Info',
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showPollutantInfo(String title, double value) {
    showDialog(
      context: context,
      builder: (context) =>
          AlertDialog(
            title: Row(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: _getStatusColor(title, value),
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 8),
                Text(title),
              ],
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Current Value: ',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      value.toStringAsFixed(1),
                      style: TextStyle(
                        fontSize: 16,
                        color: _getStatusColor(title, value),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Container(
                  height: 8,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    gradient: LinearGradient(
                      colors: [
                        Colors.green,
                        Colors.yellow,
                        Colors.orange,
                        Colors.red,
                        Colors.purple,
                        Colors.brown,
                      ],
                    ),
                  ),
                ),
                Stack(
                  children: [
                    Container(
                      height: 20,
                      child: CustomPaint(
                        painter: MarkerPainter(
                          position: _getMarkerPosition(title, value),
                          color: _getStatusColor(title, value),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Text(
                  _getPollutantInfo(title),
                  style: TextStyle(fontSize: 14),
                ),
                SizedBox(height: 8),
                Text(
                  'Safe Range: ${_getSafeRange(title)}',
                  style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text('Close'),
              ),
            ],
          ),
    );
  }

  String _getPollutantInfo(String title) {
    switch (title) {
      case 'PM2.5':
        return 'Fine particulate matter that can penetrate deep into the lungs. Sources include smoke, vehicle emissions, and industrial processes.';
      case 'CO2':
        return 'Carbon dioxide is a greenhouse gas. High indoor levels can cause drowsiness and poor air quality.';
      case 'CO':
        return 'Carbon monoxide is a toxic gas produced by incomplete combustion. Can be dangerous at high concentrations.';
      case 'C6H6':
        return 'Benzene is a volatile organic compound found in gasoline and smoke. Long-term exposure should be minimized.';
      case 'NH3':
        return 'Ammonia is a pungent gas that can irritate eyes and respiratory system. Common in cleaning products.';
      case 'VOCs':
        return 'Volatile Organic Compounds are emitted from many household products and can cause various health effects.';
      default:
        return 'Information not available';
    }
  }

  String _getSafeRange(String title) {
    switch (title) {
      case 'PM2.5':
        return '0-12 μg/m³';
      case 'CO2':
        return '400-1000 ppm';
      case 'CO':
        return '0-9 ppm';
      case 'C6H6':
        return '0-2 ppb';
      case 'NH3':
        return '0-25 ppm';
      case 'VOCs':
        return '0-500 ppb';
      default:
        return 'Not specified';
    }
  }

  String _getAQIStatus(int aqi) {
    if (aqi <= 50) return 'Good';
    if (aqi <= 100) return 'Moderate';
    if (aqi <= 150) return 'Unhealthy for Sensitive Groups';
    if (aqi <= 200) return 'Unhealthy';
    if (aqi <= 300) return 'Very Unhealthy';
    return 'Hazardous';
  }

  Color _getAQIColor(int aqi) {
    if (aqi <= 50) return Colors.green;
    if (aqi <= 100) return Colors.yellow;
    if (aqi <= 150) return Colors.orange;
    if (aqi <= 200) return Colors.red;
    if (aqi <= 300) return Colors.purple;
    return Colors.brown;
  }

  Color _getStatusColor(String type, double value) {
    switch (type) {
      case 'PM2.5':
        if (value <= 12.0) return Colors.green;
        if (value <= 35.4) return Colors.yellow;
        if (value <= 55.4) return Colors.orange;
        if (value <= 150.4) return Colors.red;
        if (value <= 250.4) return Colors.purple;
        return Colors.brown;
      case 'CO2':
        if (value <= 1000) return Colors.green;
        if (value <= 2000) return Colors.yellow;
        if (value <= 5000) return Colors.orange;
        return Colors.red;
    // Add other cases for different pollutants
      default:
        return Colors.grey;
    }
  }

  double _getMarkerPosition(String type, double value) {
    switch (type) {
      case 'PM2.5':
        return value.clamp(0, 500) / 500;
      case 'CO2':
        return value.clamp(0, 5000) / 5000;
    // Add other cases
      default:
        return 0;
    }
  }

  Widget _buildAQICategoryButton({
    required String label,
    required String range,
    required Color color,
    Color textColor = Colors.white,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          showDialog(
            context: context,
            builder: (context) =>
                AlertDialog(
                  title: Row(
                    children: [
                      Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                        ),
                      ),
                      SizedBox(width: 8),
                      Text(label),
                    ],
                  ),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'AQI Range: $range',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        _getAQICategoryDescription(label),
                        style: TextStyle(fontSize: 13),
                      ),
                    ],
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text('Close'),
                    ),
                  ],
                ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.3),
                blurRadius: 3,
                offset: Offset(0, 2),
              ),
            ],
            border: Border.all(
              color: Colors.white.withOpacity(0.3),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                ),
              ),
              SizedBox(width: 4),
              Icon(
                Icons.info_outline,
                size: 12,
                color: textColor,
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getAQICategoryDescription(String category) {
    switch (category) {
      case 'Good':
        return 'Air quality is satisfactory, and air pollution poses little or no risk.';
      case 'Moderate':
        return 'Air quality is acceptable; however, some pollutants may be a concern for sensitive people.';
      case 'USG':
        return 'Members of sensitive groups may experience health effects. General public is less likely to be affected.';
      case 'Unhealthy':
        return 'Everyone may begin to experience health effects. Sensitive groups may experience more serious effects.';
      case 'Very Unhealthy':
        return 'Health alert: everyone may experience more serious health effects.';
      case 'Hazardous':
        return 'Health warnings of emergency conditions. Entire population is likely to be affected.';
      default:
        return '';
    }
  }
}

class AQISpeedometerPainter extends CustomPainter {
  final double aqi;
  final double progress;
  final double startAngle = 150;
  final double sweepAngle = 240;

  AQISpeedometerPainter(this.aqi, this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2;

    // Draw outer circle
    final outerCirclePaint = Paint()
      ..color = Colors.grey[200]!
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawCircle(center, radius * 0.85, outerCirclePaint);

    // Draw the colored arcs with gradient
    final rect = Rect.fromCircle(center: center, radius: radius * 0.8);
    final ranges = [
      {
        'max': 50,
        'color': Colors.green.shade400,
        'gradientColor': Colors.green.shade600
      },
      {
        'max': 100,
        'color': Colors.yellow.shade600,
        'gradientColor': Colors.yellow.shade800
      },
      {
        'max': 150,
        'color': Colors.orange.shade400,
        'gradientColor': Colors.orange.shade700
      },
      {
        'max': 200,
        'color': Colors.red.shade400,
        'gradientColor': Colors.red.shade700
      },
      {
        'max': 300,
        'color': Colors.purple.shade400,
        'gradientColor': Colors.purple.shade700
      },
      {
        'max': 500,
        'color': Colors.brown.shade400,
        'gradientColor': Colors.brown.shade700
      },
    ];

    double startRadian = startAngle * math.pi / 180;
    final sectionAngle = sweepAngle / ranges.length;

    // Draw arcs
    for (int i = 0; i < ranges.length; i++) {
      final gradient = SweepGradient(
        colors: [
          ranges[i]['color'] as Color,
          ranges[i]['gradientColor'] as Color
        ],
        stops: const [0.0, 1.0],
        startAngle: startRadian,
        endAngle: startRadian + (sectionAngle * math.pi / 180),
      );

      final paint = Paint()
        ..shader = gradient.createShader(rect)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 35
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(
          rect, startRadian, sectionAngle * math.pi / 180, false, paint);
      startRadian += sectionAngle * math.pi / 180;
    }

    // Enhanced arrow animation
    final needleLength = radius * 0.75;
    final needleAngle = _getAngleForValue(aqi) * progress;
    final needleRadian = (startAngle + needleAngle) * math.pi / 180;

    // Draw animated arrow with tail
    final arrowPath = Path();

    // Arrow tail points
    final tailWidth = 8.0;
    final tailLength = 20.0;
    final tailRadian = needleRadian + math.pi;

    arrowPath.moveTo(
      center.dx + tailWidth * math.cos(tailRadian + math.pi / 2),
      center.dy + tailWidth * math.sin(tailRadian + math.pi / 2),
    );

    // Main arrow point
    arrowPath.lineTo(
      center.dx + needleLength * math.cos(needleRadian),
      center.dy + needleLength * math.sin(needleRadian),
    );

    arrowPath.lineTo(
      center.dx + tailWidth * math.cos(tailRadian - math.pi / 2),
      center.dy + tailWidth * math.sin(tailRadian - math.pi / 2),
    );

    // Tail curve
    arrowPath.lineTo(
      center.dx + tailLength * math.cos(tailRadian),
      center.dy + tailLength * math.sin(tailRadian),
    );

    arrowPath.close();

    // Arrow gradient
    final arrowGradient = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Colors.red.shade700,
        Colors.red.shade900,
      ],
    );

    // Draw arrow shadow
    canvas.drawShadow(arrowPath, Colors.black, 4.0, true);

    // Draw arrow with gradient
    canvas.drawPath(
      arrowPath,
      Paint()
        ..shader = arrowGradient.createShader(Rect.fromCenter(
          center: center,
          width: needleLength,
          height: needleLength,
        ))
        ..style = PaintingStyle.fill,
    );

    // Draw center circle with gradient
    final centerGradient = RadialGradient(
      colors: [
        Colors.grey[300]!,
        Colors.grey[400]!,
      ],
      stops: const [0.7, 1.0],
    );

    // Outer center circle
    canvas.drawCircle(
      center,
      12,
      Paint()
        ..shader = centerGradient.createShader(
          Rect.fromCircle(center: center, radius: 12),
        ),
    );

    // Inner center circle
    canvas.drawCircle(
      center,
      6,
      Paint()
        ..color = Colors.grey[600]!,
    );

    // Add subtle shine effect to the arrow
    if (progress > 0) {
      final shinePaint = Paint()
        ..color = Colors.white.withOpacity(0.2)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2;

      canvas.drawPath(arrowPath, shinePaint);
    }
  }

  double _getAngleForValue(double value) {
    return (value / 500) * sweepAngle;
  }

  @override
  bool shouldRepaint(covariant AQISpeedometerPainter oldDelegate) {
    return oldDelegate.aqi != aqi || oldDelegate.progress != progress;
  }
}

class MarkerPainter extends CustomPainter {
  final double position;
  final Color color;

  MarkerPainter({required this.position, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(size.width * position, 0)
      ..lineTo(size.width * position - 5, 10)..lineTo(
          size.width * position + 5, 10)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}