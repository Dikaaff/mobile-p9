import 'package:permission_handler/permission_handler.dart';

enum StatusIzin {
  diberikan,
  ditolak,
  ditolakPermanen,
}

Future<StatusIzin> mintaIzinKamera() async {
  final status = await Permission.camera.request();
  return _ubahStatus(status);
}

Future<StatusIzin> mintaIzinGaleri() async {
  final status = await Permission.photos.request();
  return _ubahStatus(status);
}

StatusIzin _ubahStatus(PermissionStatus status) {
  if (status.isGranted) return StatusIzin.diberikan;
  if (status.isPermanentlyDenied) return StatusIzin.ditolakPermanen;
  return StatusIzin.ditolak;
}

Future<void> bukaPengaturanAplikasi() async {
  await openAppSettings();
}
