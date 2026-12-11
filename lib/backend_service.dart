import 'package:supabase_flutter/supabase_flutter.dart';

class BackendService {
  final SupabaseClient supabase = Supabase.instance.client;

  // Rider ka data fetch karne ke liye function
  Future<Map<String, dynamic>?> getRiderData(String mobile) async {
    try {
      print("========== QUERY START ==========");
      print("Mobile dhund rahe hain: $mobile");
      
      final response = await supabase
          .from('Rider')
          .select()
          .eq('mobile', mobile)
          .maybeSingle();
          
      print("SUPABASE KA RESPONSE: $response");
      print("========== QUERY END ==========");
      return response;
      
    } catch (e) {
      print("========== EXACT ERROR ==========");
      print(e.toString());
      print("=================================");
      return null;
    }
  }

  // Order accept karne ke liye function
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