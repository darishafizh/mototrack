import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/providers.dart';
import '../../../../core/database/app_database.dart';

final serviceLogsForMotorProvider =
    StreamProvider.family<List<ServiceLog>, int>((ref, motorId) {
  return ref.watch(serviceLogRepositoryProvider).watchForMotor(motorId);
});
