
import 'api_service.dart';

class WalletService {
  static Future<double?> getBalance(String token) async {
    final (code, data) = await ApiService.walletBalance(token);
    if (code == 200 && data != null) {
      final b = data['balance'];
      if (b is num) return b.toDouble();
    }
    return null;
  }
}
