import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import 'login_provider.dart';
import 'otp_provider.dart';

final List<SingleChildWidget> providers = [
  ChangeNotifierProvider(create: (_) => LoginProvider()),
  ChangeNotifierProvider(create: (_) => OtpProvider()),
];
