import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:officeplus/src/auth/auth_controller.dart';
import 'package:officeplus/src/auth/auth_login_view.dart';
import 'package:officeplus/src/components/custom_landing.dart';
import 'package:officeplus/src/models/user.dart';
import 'package:officeplus/src/notifications.dart';

import 'home/home_view.dart';
import 'settings/settings_controller.dart';

class MyApp extends StatefulWidget {
  const MyApp({
    super.key,
    required this.settingsController,
    required this.authController
  });

  final SettingsController settingsController;
  final AuthController authController;

  @override
  State<MyApp> createState() => _MyState();
}

class _MyState extends State<MyApp> {
  late User? _user;
  late bool initComplete = false;

  void nullifyUser() {
    setState(() {
      _user = null;
      initComplete = true;
    });
  }

  void initUser(User? user) {
    setState(() {
      _user = user;
      initComplete = true;
    });
  }

  @override
  void initState() {
    super.initState();

    Notifications().initNotification().then((value) {
      widget.authController.auth().then((user) {
        widget.authController.tokenExpiryDuration().then((duration) {
          if (duration == null) {
            nullifyUser();
          } else {
            widget.authController.testConnection().then((connection) {
              if (connection) {
                if (duration.inHours > 1) {
                  initUser(user);
                } else {
                  widget.authController.refresh().then((user) {
                    initUser(user);
                  }).catchError((e) {
                    nullifyUser();
                  });
                }
              } else {
                nullifyUser();
              }
            });
          }
        }).catchError((e) {
          nullifyUser();
        });
      }).catchError((e) {
        nullifyUser();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    // Glue the SettingsController to the MaterialApp.
    //
    // The ListenableBuilder Widget listens to the SettingsController for changes.
    // Whenever the user updates their settings, the MaterialApp is rebuilt.
    return ListenableBuilder(
      listenable: widget.settingsController,
      builder: (BuildContext context, Widget? child) {
        return MaterialApp(
          // Providing a restorationScopeId allows the Navigator built by the
          // MaterialApp to restore the navigation stack when a user leaves and
          // returns to the app after it has been killed while running in the
          // background.
          restorationScopeId: 'app',

          // Provide the generated AppLocalizations to the MaterialApp. This
          // allows descendant Widgets to display the correct translations
          // depending on the user's locale.
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [
            Locale('en', ''), // English, no country code
          ],

          // Use AppLocalizations to configure the correct application title
          // depending on the user's locale.
          //
          // The appTitle is defined in .arb files found in the localization
          // directory.
          onGenerateTitle: (BuildContext context) =>
          AppLocalizations.of(context)!.appTitle,

          // Define a light and dark color theme. Then, read the user's
          // preferred ThemeMode (light, dark, or system default) from the
          // SettingsController to display the correct theme.
          theme: ThemeData(
              textTheme: GoogleFonts.nunitoSansTextTheme(
                  Theme.of(context).textTheme
              )
          ),
          darkTheme: ThemeData.dark(),
          themeMode: widget.settingsController.themeMode,

          // Define a function to handle named routes in order to support
          // Flutter web url navigation and deep linking.
          onGenerateRoute: (RouteSettings routeSettings) {
            return MaterialPageRoute<void>(
              settings: routeSettings,
              builder: (BuildContext context) {
                if (initComplete) {
                  return _user == null ?
                  AuthLoginView(
                      authController: widget.authController,
                      settingsController: widget.settingsController
                  ) :
                  HomeView(
                      user: _user!,
                      settingsController: widget.settingsController
                  );
                } else {
                  return const CustomLanding();
                }
              },
            );
          },
        );
      },
    );
  }
}
