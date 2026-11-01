// ignore_for_file: non_constant_identifier_names

import 'package:flutter_dotenv/flutter_dotenv.dart';

class Env {
  const Env._();
  static final APP_ENV = dotenv.get('APP_ENV', fallback: 'production');
}
