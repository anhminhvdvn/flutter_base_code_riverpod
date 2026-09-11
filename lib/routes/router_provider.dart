import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../core/storage/token_storage.dart';
import 'app_router.dart';
import 'guards/auth_guard.dart';

final authGuardProvider = Provider<AuthGuard>((ref) {
  final tokenStorage = ref.watch(tokenStorageProvider);
  return AuthGuard(tokenStorage);
});

final appRouterProvider = Provider<AppRouter>((ref) {
  final authGuard = ref.watch(authGuardProvider);
  return AppRouter(authGuard: authGuard);
});
