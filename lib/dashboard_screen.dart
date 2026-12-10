import 'package:flutter/material.dart';
import 'map_screen.dart';
import 'backend_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class DashboardScreen extends StatefulWidget {
  final String mobile;
  const DashboardScreen({super.key, required this.mobile});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final BackendService _backendService = BackendService();
  double todayEarnings = 0.0;
  bool isOrderAvailable = false;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchRiderData();
  }

  Future<void> _fetchRiderData() async {
    final data = await _backendService.getRiderData(widget.mobile);
    if (data != null) {
      setState(() {
        todayEarnings = (data['today_earnings'] as num?)?.toDouble() ?? 0.0;
        isLoading = false;
      });
    } else {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Rider data not found in database!')),
      );
    }
  }

  void _pullNewOrder() {
    setState(() {
      isOrderAvailable = true;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('New order request received!')),
    );
  }

  void _requestPayout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Request Payout'),
        content: Text('Do you want to request payout of ₹$todayEarnings?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              // Yahan payout ka database logic aayega baad me
              setState(() {
                todayEarnings = 0.0; 
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Payout Requested! Amount reset to 0.')),
              );
            },
            child: const Text('Request'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Delivery Dashboard'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/');
            },
          )
        ],
      ),
      body: isLoading 
        ? const Center(child: CircularProgressIndicator()) 
        : Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Card(
                  elevation: 4,
                  color: Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        const Text('Today\'s Earnings', style: TextStyle(fontSize: 18)),
                        const SizedBox(height: 10),
                        Text(
                          '₹${todayEarnings.toStringAsFixed(2)}',
                          style: const TextStyle(
                              fontSize: 40, fontWeight: FontWeight.bold, color: Colors.green),
                        ),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: todayEarnings > 0 ? _requestPayout : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                          ),
                          child: const Text('Request Evening Payout'),
                        )
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 30),

                if (!isOrderAvailable)
                  ElevatedButton(
                    onPressed: _pullNewOrder,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 20),
                    ),
                    child: const Text('FIND NEW ORDERS', style: TextStyle(fontSize: 18)),
                  )
                else
                  Card(
                    color: Colors.blue[50],
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('New Delivery Request!', 
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 10),
                          const Text('Shop: Pizza Hut, Sector 15'),
                          const Text('Customer: Rahul, Sector 18'),
                          const Text('Distance: 4.5 km'),
                          const SizedBox(height: 15),
                          Row(
                            children: [
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (context) => const MapScreen()),
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                                  child: const Text('Accept & View Map', style: TextStyle(color: Colors.white)),
                                ),
                              ),
                              const SizedBox(width: 10),
                              OutlinedButton(
                                onPressed: () {
                                  setState(() {
                                    isOrderAvailable = false;
                                  });
                                },
                                child: const Text('Reject'),
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
    );
  }
}