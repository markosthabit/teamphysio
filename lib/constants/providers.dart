import 'package:physio/controller/appoinments.dart';
import 'package:physio/controller/cancelled.dart';
import 'package:physio/controller/chat.dart';
import 'package:physio/controller/dashboard.dart';
import 'package:physio/controller/doctorslist.dart';
import 'package:physio/controller/forgotpassword.dart';
import 'package:physio/controller/login.dart';
import 'package:physio/controller/map.dart';
import 'package:physio/controller/rating.dart';
import 'package:physio/controller/registration.dart';
import 'package:physio/controller/profile.dart';
import 'package:physio/controller/upcoming.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

List<SingleChildWidget> providerDeclaration = [
  ChangeNotifierProvider(create: (_) => LoginController()),
  ChangeNotifierProvider(create: (_) => RegistrationController()),
  ChangeNotifierProvider(create: (_) => ForgotPasswordController()),
  ChangeNotifierProvider(create: (_) => DashBoardController()),
  ChangeNotifierProvider(create: (_) => DoctorsListController()),
  ChangeNotifierProvider(create: (_) => ProfileController()),
  ChangeNotifierProvider(create: (_) => AppoinmentController()),
  ChangeNotifierProvider(create: (_) => ChatController()),
  ChangeNotifierProvider(create: (_) => RatingController()),
  ChangeNotifierProvider(create: (_) => UpcomingController()),
  ChangeNotifierProvider(create: (_) => CancelledController()),
  ChangeNotifierProvider(create: (_) => MapController()),
];
