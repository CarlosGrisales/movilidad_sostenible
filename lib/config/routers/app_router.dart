import 'package:appimotion_plus/ui/views/register/register_initial.dart';
import 'package:appimotion_plus/ui/views/star_trip/navigation_bar_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final navigatorKeyProvider = Provider<GlobalKey<NavigatorState>>((ref) {
  return GlobalKey<NavigatorState>();
});

final customNavigatorProvider = Provider<CustomNavigator>((ref) {
  final navigatorKey = ref.watch(navigatorKeyProvider);
  return CustomNavigator(navigatorKey.currentContext!);
});

/// Clase `CustomNavigator`
///
/// Esta clase se encarga de gestionar la navegación personalizada dentro de la aplicación.
/// Proporciona métodos y utilidades para controlar el flujo de pantallas y rutas,
/// facilitando la transición entre diferentes vistas de manera centralizada.
///
/// Ideal para mantener la lógica de navegación separada de la lógica de presentación,
/// permitiendo un código más limpio y fácil de mantener.
class CustomNavigator {
  final BuildContext context;
  CustomNavigator(this.context);

  void pop() {
    Navigator.of(context).pop();
  }

  void pushAndRemoveUntil(Widget page) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => page),
      (route) => false,
    );
  }

  void pushNamedAndRemoveUntil(String routeName, {Object? arguments}) {
    Navigator.of(context).pushNamedAndRemoveUntil(routeName, (route) => false,
        arguments: arguments);
  }

  void push(Widget page) {
    Navigator.of(context).push(MaterialPageRoute(builder: (context) => page));
  }

  void pushNamed(String routeName, {Object? arguments}) {
    Navigator.of(context).pushNamed(routeName, arguments: arguments);
  }

  void replace(Widget page) {
    Navigator.of(context)
        .pushReplacement(MaterialPageRoute(builder: (context) => page));
  }

  void pushReplacement(Widget page) {
    Navigator.of(context)
        .pushReplacement(MaterialPageRoute(builder: (context) => page));
  }

  void pushReplacementNamed(String routeName, {Object? arguments}) {
    Navigator.of(context).pushReplacementNamed(routeName, arguments: arguments);
  }
}

final appRoutes = <String, WidgetBuilder>{
  NavigationBarView.routeName: (context) => const NavigationBarView(),
  RegisterInitial.routeName: (context) => const RegisterInitial(),
};
