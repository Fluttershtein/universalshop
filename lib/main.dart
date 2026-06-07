import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/constants/app_locale.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'injection_container.dart' as di;
import 'features/cart/presentation/bloc/cart_bloc.dart';
import 'features/order/presentation/bloc/order_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<CartBloc>(
          create: (_) => di.sl<CartBloc>(),
        ),
        BlocProvider<OrderBloc>(
          create: (_) => di.sl<OrderBloc>(),
        ),
      ],
      child: ValueListenableBuilder<Locale>(
        valueListenable: AppLocale.currentLocale,
        builder: (context, locale, child) {
          return MaterialApp.router(
            title: 'Universal Shop',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: ThemeMode.light,
            locale: locale,
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,   // ✅
              GlobalWidgetsLocalizations.delegate,    // ✅
              GlobalCupertinoLocalizations.delegate,  // ✅
            ],
            supportedLocales: const [
              Locale('en'),
              Locale('uz'),
              Locale('ru'),
            ],
            routerConfig: AppRouter.router,
          );
        },
      ),
    );
  }
}