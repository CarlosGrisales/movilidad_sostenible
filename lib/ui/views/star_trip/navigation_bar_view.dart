import 'package:appimotion_plus/controllers/controllers.dart';
import 'package:appimotion_plus/controllers/manegement/module_controller.dart';
import 'package:appimotion_plus/ui/views/points/points_view.dart';
import 'package:appimotion_plus/ui/views/star_trip/star_trip_view.dart';
import 'package:appimotion_plus/ui/views/telecommuting/remote_work.dart';
import 'package:appimotion_plus/ui/views/utils_home/notifications_home_view.dart';
import 'package:appimotion_plus/ui/views/menu/widgets/custom_drawer_menu.dart';
import 'package:appimotion_plus/ui/views/utils_home/support_home_view.dart';
import 'package:appimotion_plus/ui/widgets/custom_icon_button_outlined.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart' show SvgPicture;

/// Clase `NavigationBarView`.
///
/// Este widget representa la vista principal de navegación de la aplicación, que incluye un menú de navegación inferior y un menú lateral.
///
/// ### Características:
/// - Integra un menú de navegación inferior con múltiples destinos.
/// - Incluye un menú lateral (drawer) con información del usuario.
/// - Permite cambiar entre diferentes vistas según la opción seleccionada en la barra de navegación.
/// - Observa el ciclo de vida de la aplicación para manejar eventos como reanudar o pausar.
///
/// ### Parámetros:
/// - **`user`**: Modelo del usuario que contiene información como nombre y dependencia.
///
/// ### Ejemplo de uso:
/// ```dart
/// Navigator.pushNamed(
///   context,
///   NavigationBarView.routeName,
///   arguments: userModel,
/// );
/// ```

final navigatorKey = GlobalKey<NavigatorState>();

class NavigationBarView extends StatelessWidget {
  static const routeName = 'inicio';
  const NavigationBarView({super.key});

  @override
  Widget build(BuildContext context) {
    final user = ModalRoute.of(context)?.settings.arguments;
    if (user is! GetUserModel) {
      // Manejo del caso en que `user` no sea del tipo esperado o sea `null`
      return const Center(
        child: Text('Error: Usuario no válido'),
      );
    }

    return NavigationMenu(
      user: user,
    );
  }
}

class NavigationMenu extends ConsumerStatefulWidget {
  final GetUserModel user;
  const NavigationMenu({super.key, required this.user});

  @override
  ConsumerState<NavigationMenu> createState() => _NavigationMenuState();
}

class _NavigationMenuState extends ConsumerState<NavigationMenu>
    with WidgetsBindingObserver {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int currentPageIndex = 1;
  late final ModuleController _module;
  final userDataPrefs = UserDataPrefs();
  late String userFullName = "";
  late String userDependency = "";
  List<ModuleData>? _moduleInfo;
  bool moduleTeletrabajo = true;

  void _openDrawer() {
    _scaffoldKey.currentState!.openDrawer();
  }

  @override
  void initState() {
    super.initState();
    _module = ref.read(moduleControllerProvider);
    _loadModuleInfo();
    _loadPreferences();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this); // Desregistrar el observer
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // La aplicación ha vuelto a estar activa desde el segundo plano.
      // Aquí puedes agregar lógica para reanudar cualquier tarea en segundo plano.
    } else if (state == AppLifecycleState.paused) {
      // La aplicación pasó a segundo plano.
      // Aquí puedes pausar tareas o guardar datos si es necesario.
    }
  }

  Future<void> _loadModuleInfo() async {
    final module = await _module.getModuleController();
    if (!mounted) return; // Verifica si el widget aún está montado
    setState(() {
      _moduleInfo = module?.data;
      // Verifica si existe un módulo con moduleCode = 1 y actualiza moduleTeletrabajo en consecuencia
      moduleTeletrabajo = _moduleInfo?.any((moduleData) =>
              moduleData.moduleCode == 1 && moduleData.isActive) ??
          false;
    });
  }

  Future<void> _loadPreferences() async {
    userFullName = (await userDataPrefs.getUserFullName());
    userDependency = (await userDataPrefs.getUserDependency());
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        key: _scaffoldKey,
        drawer: CustomDrawerMenu(
          navigatorKey: navigatorKey,
          getUser: widget.user,
          userName: userFullName,
          userDependency: userDependency,
        ),
        drawerEnableOpenDragGesture: false,
        extendBody: true,
        bottomNavigationBar: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Align(
                alignment: const AlignmentDirectional(0, -1),
                child: Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(22, 48, 22, 0),
                  child: Container(
                    width: MediaQuery.sizeOf(context).width,
                    height: 80,
                    decoration: const BoxDecoration(),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Ícono del menú alineado a la izquierda
                        if (currentPageIndex ==
                            1) // Verifica si currentPageIndex es igual a 1
                          CustomIconButtonOutlined(
                            color: const Color(0xFF003087),
                            onPressed: () {
                              _openDrawer();
                            },
                            icon: const Icon(
                              Icons.menu,
                              size: 20,
                              color: Color(0xFF003087),
                            ),
                          ),

                        // Espaciador flexible para empujar los iconos de la derecha
                        const Spacer(),

                        // Íconos alineados a la derecha, colocados juntos
                        Row(
                          mainAxisSize: MainAxisSize
                              .min, // Ajusta el tamaño para que no se expandan
                          children: [
                            if (currentPageIndex == 1)
                              Padding(
                                padding: const EdgeInsetsDirectional.fromSTEB(
                                    0, 0, 22, 0),
                                child: CustomIconButtonOutlined(
                                  color: const Color(0xFF003087),
                                  onPressed: () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const NotificationstHomeView(),
                                    ),
                                  ),
                                  icon: SvgPicture.asset(
                                    'assets/icons/notificaciones.svg',
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                            if (currentPageIndex ==
                                1) // Verifica si currentPageIndex es igual a 1
                              Padding(
                                padding: const EdgeInsetsDirectional.fromSTEB(
                                    0, 0, 22, 0),
                                child: CustomIconButtonOutlined(
                                  color: const Color(0xFF003087),
                                  onPressed: () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const SupportHomeView(),
                                    ),
                                  ),
                                  icon: SvgPicture.asset(
                                    'assets/icons/soporte.svg',
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const Spacer(),
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  decoration: const BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black12,
                          spreadRadius: 5,
                          blurRadius: 7),
                    ],
                    borderRadius: BorderRadius.all(
                      Radius.circular(50.0),
                    ),
                    color: Colors.white,
                  ),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.all(
                      Radius.circular(50.0),
                    ),
                    child: NavigationBarTheme(
                      data: NavigationBarThemeData(
                        indicatorColor:
                            Colors.transparent, // Quitar sombra o indicador
                        labelTextStyle:
                            WidgetStateProperty.resolveWith<TextStyle>(
                          (Set<WidgetState> states) {
                            if (states.contains(WidgetState.selected)) {
                              return const TextStyle(
                                color: Color(
                                    0xFF003087), // Color del texto seleccionado
                                fontWeight: FontWeight.bold,
                              );
                            }
                            return const TextStyle(
                              color: Color(
                                  0xFF949695), // Color del texto no seleccionado
                            );
                          },
                        ),
                      ),
                      //navegación parte inferior
                      child: NavigationBar(
                        surfaceTintColor: Colors.white,
                        //indicatorColor: Colors.red,
                        onDestinationSelected: (int index) {
                          setState(() {
                            currentPageIndex = index;
                          });
                        },
                        backgroundColor: Colors.white,
                        selectedIndex: currentPageIndex,
                        destinations: <Widget>[
                          NavigationDestination(
                            selectedIcon: Image.asset(
                              'assets/images/Points.png',
                              width: 23,
                              height: 23,
                              fit: BoxFit.fill,
                            ),
                            icon: Image.asset(
                              'assets/images/Points_g.png',
                              width: 20,
                              height: 20,
                              fit: BoxFit.fill,
                            ),
                            label: AppLocalizations.of(context)!.points,
                          ),
                          NavigationDestination(
                            selectedIcon: Image.asset(
                              'assets/images/Start.png',
                              width: 23,
                              height: 23,
                              fit: BoxFit.fill,
                            ),
                            icon: Image.asset(
                              'assets/images/Start_g.png',
                              width: 20,
                              height: 20,
                              fit: BoxFit.fill,
                            ),
                            label: AppLocalizations.of(context)!.newTrip,
                          ),
                          NavigationDestination(
                            enabled: moduleTeletrabajo,
                            selectedIcon: Image.asset(
                              'assets/images/Telecommuting.png',
                              width: 23,
                              height: 23,
                              fit: BoxFit.fill,
                            ),
                            icon: Image.asset(
                              'assets/images/Telecommuting_g.png',
                              width: 20,
                              height: 20,
                              fit: BoxFit.fill,
                            ),
                            label: AppLocalizations.of(context)!
                                .global_telecommuting_text,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        body: <Widget>[
          const PointScreen(),

          const StarTripView(),

          /// Messages page
          const RemoteWork(),
          //    const RemoteWork(),
        ][currentPageIndex],
      ),
    );
  }
}
