import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:appimotion_plus/ui/views/utils_home/dialogs/favorite_trip_dialog.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final favoriteTripDialogProvider =
    Provider.autoDispose<FavoriteTripDialog>((ref) {
  final context = ref.watch(navigatorKeyProvider).currentContext!;
  return FavoriteTripDialog(context: context);
});
