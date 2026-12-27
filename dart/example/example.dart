// Example: credentials come from HITECHCLOUD_TOKEN.
// Run: dart run example/example.dart
import 'package:hitechcloud_managed_services/hitechcloud_managed_services.dart';

Future<void> main() async {
  final client = ManagedServices();
  try {
    final result = await client.services.service();
    print(result);
  } on ApiException catch (e) {
    print('HTTP ${e.status} ${e.code ?? ''}: ${e.message}');
  } finally {
    client.close();
  }
}
