import 'package:logger/logger.dart';

final logger = Logger();

void handleError(Object error, [StackTrace? stackTrace]) {
  logger.e("Error caught: $error");
  // Có thể show dialog, snackbar...
}
