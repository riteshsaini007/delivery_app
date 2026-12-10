import 'package:supabase_flutter/supabase_flutter.dart';

class BackendService {
  final SupabaseClient supabase = Supabase.instance.client;

  // Rider ka data fetch karne ke liye function
  Future<Map<String, dynamic>?> getRiderData(String mobile) async {
    try {
      final response = await supabase
          .from('Rider')
          .select()
          .eq('mobile', mobile)
          .maybeSingle();
      return response;
    } catch (e) {
      print('Error fetching rider: $e');
      return null;
    }
  }

  // Order accept karne ke liye function (aage kaam aayega)
  Future<void> acceptOrder(String riderId, String shop, String customer, double amount) async {
    try {
      await supabase.from('Orders').insert({
        'rider_id': riderId,
        'shop_address': shop,
        'customer_address': customer,
        'amount': amount,
        'status': 'pending',
      });
    } catch (e) {
      print('Error accepting order: $e');
    }
  }
}