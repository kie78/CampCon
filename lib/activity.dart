import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

enum RideStatus { pending, accepted, canceled }

class ActivityScreen extends StatefulWidget {
  const ActivityScreen({super.key});

  @override
  State<ActivityScreen> createState() => _ActivityScreenState();
}

class _ActivityScreenState extends State<ActivityScreen> {
  // sample data
  List<Map<String, dynamic>> _rides = [
        {
          'from': 'North Gate',
          'to': 'Main Library',
          'driver': 'Alice',
          'vehicle': 'Sedan',
          'date': 'Oct 20, 2025',
          'fare': '\$4.50',
          'status': RideStatus.pending,
        },
        {
          'from': 'Hostel A',
          'to': 'Sports Complex',
          'driver': 'Bob',
          'vehicle': 'Hatchback',
          'date': 'Oct 19, 2025',
          'fare': '\$3.00',
          'status': RideStatus.accepted,
        },
        {
          'from': 'Cafeteria',
          'to': 'Auditorium',
          'driver': 'Carol',
          'vehicle': 'SUV',
          'date': 'Oct 18, 2025',
          'fare': '\$6.25',
          'status': RideStatus.canceled,
        },
      ];

  void _showCancelDialog(int rideIndex) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.grey.shade900,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Are You Certain You\'d like To Cancel This Ride?',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // No Button
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.only(right: 8),
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(50),
                          border: Border.all(
                            color: Colors.white,
                            width: 2,
                          ),
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () {
                              Navigator.of(context).pop();
                            },
                            borderRadius: BorderRadius.circular(50),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                vertical: 12,
                              ),
                              alignment: Alignment.center,
                              child: const Text(
                                'No',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    // Yes Button
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.only(left: 8),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFff1744), Color(0xFFc62828)],
                          ),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () {
                              setState(() {
                                _rides[rideIndex]['status'] = RideStatus.canceled;
                              });
                              Navigator.of(context).pop();
                            },
                            borderRadius: BorderRadius.circular(50),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                vertical: 12,
                              ),
                              alignment: Alignment.center,
                              child: const Text(
                                'Yes',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Column(
          children: [
            // Header with gradient
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFFff1744), Color(0xFFc62828)],
                ),
              ),
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 24,
                left: 24,
                right: 24,
                bottom: 24,
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        'assets/images/location.png',
                        width: 28,
                        height: 28,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Campus Connect',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // Centered heading
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: Center(
                child: Text(
                  'Activity',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            // Main content
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: _rides.asMap().entries.map((entry) {
                      return _buildRideCard(context, entry.value, entry.key);
                    }).toList(),
                  ),
                ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.black,
          border: Border(
            top: BorderSide(
              color: Colors.white.withOpacity(0.1),
              width: 1,
            ),
          ),
        ),
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _navItem(context, Icons.account_circle_outlined, 'Account', false),
            _navItem(context, Icons.home, 'Home', false),
            _navItem(context, Icons.show_chart, 'Activity', true),
          ],
        ),
      ),
      ),
    );
  }

  Widget _navItem(BuildContext context, IconData icon, String label, bool isActive) {
    return InkWell(
      onTap: () {
        switch (label) {
          case 'Account':
            Navigator.of(context).pushReplacementNamed('/account');
            break;
          case 'Home':
            Navigator.of(context).pushReplacementNamed('/');
            break;
          case 'Activity':
            Navigator.of(context).pushReplacementNamed('/activity');
            break;
        }
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFFff1744).withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: isActive
              ? Border.all(
                  color: const Color(0xFFff1744).withOpacity(0.3),
                  width: 1,
                )
              : null,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isActive ? const Color(0xFFff1744) : Colors.white60,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isActive ? const Color(0xFFff1744) : Colors.white60,
                fontSize: 12,
                fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRideCard(BuildContext context, Map<String, dynamic> r, int index) {
    final status = r['status'] as RideStatus;
    final isAccepted = status == RideStatus.accepted;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.black,
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
          width: 2,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${r['from']} → ${r['to']}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            r['driver'],
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 4),
          Text(
            r['vehicle'],
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 4),
          Text(
            r['date'],
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 4),
          Text(
            r['fare'],
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: isAccepted ? MainAxisAlignment.spaceBetween : MainAxisAlignment.end,
            children: [
              if (isAccepted) ...[
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pushNamed('/trackride');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: const Color(0xFFff1744),
                    side: const BorderSide(
                      color: Color(0xFFff1744),
                      width: 2,
                    ),
                  ),
                  child: const Text('Track Ride'),
                ),
                ElevatedButton(
                  onPressed: () {
                    _showCancelDialog(index);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFff1744),
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Cancel'),
                ),
              ],
              _statusChip(status),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statusChip(RideStatus status) {
    switch (status) {
      case RideStatus.accepted:
        return Chip(
          label: const Text('Accepted'),
          backgroundColor: Colors.green.withOpacity(0.12),
          labelStyle: const TextStyle(color: Colors.green),
        );
      case RideStatus.pending:
        return Chip(
          label: const Text('Pending'),
          backgroundColor: Colors.orange.withOpacity(0.12),
          labelStyle: const TextStyle(color: Colors.orange),
        );
      case RideStatus.canceled:
        return Chip(
          label: const Text('Canceled'),
          backgroundColor: Colors.red.withOpacity(0.12),
          labelStyle: const TextStyle(color: Colors.red),
        );
    }
  }
}
