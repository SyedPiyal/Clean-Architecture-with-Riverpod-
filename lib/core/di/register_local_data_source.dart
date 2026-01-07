import '../../features/authentication/data/share_pref_impl/share_pref_impl.dart';
import '../../features/authentication/domain/share_pref/share_pref.dart';
import '../injectable/configure_dependencies.dart';

Future<void> registerLocalDataSource() async {
  getIt.registerLazySingleton<SharePrefer>(() => SharePreferImpl());
}
