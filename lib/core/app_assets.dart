class AppAssets {
  static const images = 'assets/images/solar-png';
  static const models = 'assets/images/solar-glb';

  static String planetImage(String fileName) => '$images/$fileName.png';
  static String planetModel(String fileName) => '$models/$fileName.glb';
  static const appBarBackground = '$images/appbar.png';
}