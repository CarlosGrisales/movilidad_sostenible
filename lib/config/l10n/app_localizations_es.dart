// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get account_and_privacy_english_language => 'Inglés';

  @override
  String get account_and_privacy_spanish_language => 'Español';

  @override
  String get global_telecommuting_text => 'Teletrabajo';

  @override
  String get global_carpooling_text => 'Vehículo compartido';

  @override
  String get global_business_route_text => 'Ruta Empresarial';

  @override
  String get there_are_no_routes => 'No hay rutas disponibles';

  @override
  String get global_points_text => 'Puntos';

  @override
  String get global_timeout_exception =>
      'La solicitud tardó demasiado en completarse';

  @override
  String get test => 'Inicia Sesión';

  @override
  String get loginWithMicrosoft => 'Iniciar Sesión';

  @override
  String get loginWithADFS => 'Entra con ADFS';

  @override
  String get appimotionAccount => '¿No tienes cuenta en Appimotion+?';

  @override
  String get maintenancewindow =>
      'Estamos realizando tareas de mantenimiento, disculpa las molestias. Por favor intenta ingresar nuevamente más tarde.';

  @override
  String get recommendDistance => 'Para esta distancia te recomendamos:';

  @override
  String get singUp => 'Regístrate';

  @override
  String get bussinesEmail => 'Correo Electrónico';

  @override
  String get invalidEmail => 'Correo electrónico inválido';

  @override
  String get pendingTrips => 'Mis viajes pendientes';

  @override
  String get pending_trips_view_title_text => 'Mis viajes pendientes';

  @override
  String pending_trips_view_subtitle_text(
      String originAddress, String destinationAddress) {
    return 'Desde: $originAddress \nHasta: $destinationAddress';
  }

  @override
  String get pending_trips_view_address_text => 'Hora de salida';

  @override
  String get pending_trips_view_date_text => 'Fecha de salida';

  @override
  String get pending_trips_view_error_start_trip_text =>
      'Lo sentimos, pero el viaje no puede comenzar todavía. La fecha y hora programadas aún no han llegado.';

  @override
  String get reSend => 'Reenviar';

  @override
  String get verification => 'Verificación';

  @override
  String get verificationMessage =>
      'Recibirás un código de verificación en tu correo electrónico';

  @override
  String get verificationQuestion => 'Mensaje de Verificación';

  @override
  String get popUpMessage =>
      'El código que ingresaste es incorrecto, por favor inténtalo de nuevo.';

  @override
  String get givenNames => 'Nombres';

  @override
  String get lastName => 'Apellido';

  @override
  String get dateBirth => 'Fecha de Nacimiento';

  @override
  String get cellphone => 'Número de Celular';

  @override
  String get user_controller_delete_account_title => 'Eliminación Exitosa';

  @override
  String get user_controller_delete_account_description =>
      'Lamentamos que tengas que irte';

  @override
  String get user_configuration_controller_code_send_text => 'Código enviado';

  @override
  String get register_verification_code_error_validation_text =>
      'Por favor ingrese el codigo completo';

  @override
  String get register_form_first_information_gender_text => 'Género';

  @override
  String get register_form_first_information_gender_picker =>
      'Seleccione el género';

  @override
  String get fieldswith => 'Todos los campos con (*) son obligatorios';

  @override
  String get address => 'Dirección';

  @override
  String get register_form_work_information_headquarter_text => 'Sede Habitual';

  @override
  String get register_form_work_information_work_zone_text => 'Zona Laboral';

  @override
  String get register_form_work_information_dependency_text => 'Dependencia';

  @override
  String get register_form_work_information_work_days_text => 'Días Laborables';

  @override
  String get register_form_work_information_term_conditions_text =>
      'Aceptación de ';

  @override
  String get register_form_work_information_term_conditions =>
      'términos y condiciones';

  @override
  String get register_form_work_information_personal_data_text =>
      'Acepto uso de ';

  @override
  String get register_form_work_information_personal_data => 'datos personales';

  @override
  String get register_form_work_information_headquarter_picker =>
      'Seleccione sede habitual';

  @override
  String get register_form_work_information_work_zone_picker =>
      'Seleccione una zona';

  @override
  String get register_form_work_information_dependency_picker =>
      'Seleccione la dependencia';

  @override
  String register_form_work_information_days_picker(String days) {
    String _temp0 = intl.Intl.selectLogic(
      days,
      {
        'Mo': 'Lunes',
        'Tu': 'Martes',
        'Wed': 'Miercoles',
        'Thur': 'Jueves',
        'Fri': 'Viernes',
        'Sat': 'Sabado',
        'Sun': 'Domingo',
        'other': 'they',
      },
    );
    return '$_temp0';
  }

  @override
  String get register_form_work_information_error_days_worked =>
      'Por favor, selecciona los dias laborales';

  @override
  String get register_form_transport_error_vehicles_selected =>
      'Por favor, selecciona un medio de transporte';

  @override
  String get usualTransport => 'Medio de transporte habitual';

  @override
  String get errorMessage => 'Ha ocurrido un error, intentelo nuevamente';

  @override
  String get errorMessageCredentials =>
      'Regístrate en Appimotion+ o corrige tus credenciales';

  @override
  String get errorUserAlreadyRegister =>
      'Usuario registrado, por favor inicie sesión';

  @override
  String get unknownError => 'Error descnocido';

  @override
  String get pleaseGivenNames => 'Por favor, ingresa tu nombre';

  @override
  String get pleaseLastName => 'Por favor, ingresa tu apellido';

  @override
  String get pleaseBirthDate => 'Por favor, ingresa tu fecha de nacimiento';

  @override
  String get pleaseCellphone => 'Por favor, ingresa tu número de celular';

  @override
  String get pleaseGender => 'Por favor, selecciona un género';

  @override
  String get pleasePrefix => 'Por favor, selecciona un prefijo de país';

  @override
  String get direccionAlert => 'Por favor, ingrese la dirección de residencia';

  @override
  String get zoneAlert => 'Por favor, seleccione una zona';

  @override
  String get dependenciaAlert => 'Por favor, seleccione una dependencia';

  @override
  String get sedeAlert => 'Por favor, seleccione una sede';

  @override
  String get terminosCondicionesAlert =>
      'Debes aceptar los términos y condiciones para avanzar';

  @override
  String get tratamientosDatosPersonalesAlert =>
      'Debes aceptar el tratamiento de datos personales para avanzar';

  @override
  String get registrationSuccessful => 'Registro Exitoso';

  @override
  String get registrationSuccessfulDescription =>
      'Ingrese su usuario y contraseña';

  @override
  String get locationDenied =>
      'Appimoption+ necesita acceder a su ubicacion actual para funcionar correctamente.';

  @override
  String get gpsDisabled =>
      'El Gps esta deshabilitado. \nAppimoption+ necesita acceder a su ubicacion actual para funcionar correctamente.';

  @override
  String get openSettings => 'Ir a ajustes';

  @override
  String get newTrip => 'Nuevo Viaje';

  @override
  String get remote_work_title_text => 'Teletrabajo';

  @override
  String get remote_work_watch_telecommuting_text => 'Ver mis teletrabajos';

  @override
  String get remote_work_working_remotely_today_text => 'Reportar hoy';

  @override
  String get remote_work_report_full_time_text => 'Jornada completa';

  @override
  String get mytelecommuniting => 'Mis teletrabajos';

  @override
  String get points_view_error_load_campaigns_text =>
      'Estamos en un nuevo periodo de acumulación, registra tus viajes en Appimotion+ y visualiza aquí tus puntos';

  @override
  String get points_view_campaign_title_text => 'Campañas actuales';

  @override
  String get points_view_soon_campaign_title_text => 'Próximas campañas';

  @override
  String custom_card_campaign_points_dates_text(
      Object dateEnd, Object dateStart) {
    return '$dateStart - $dateEnd';
  }

  @override
  String get custom_card_campaign_points_redeem_text =>
      'Redime tus puntos hasta el';

  @override
  String get custom_card_campaign_available_points_text => 'Puntos disponibles';

  @override
  String get custom_card_campaign_points_redeemed_text => 'Redimidos';

  @override
  String get custom_card_campaign_points_accumulated_text => 'Acumulados';

  @override
  String get custom_card_campaign_points_campaign_ended_text =>
      'Campaña finalizada';

  @override
  String get campaign_details_view_button_redeem_text => 'Redimir';

  @override
  String get award_controller_dialog_view_title_text =>
      '¡Has redimido con éxito tus puntos!';

  @override
  String get custom_list_tile_redeem_points_appbar_text => 'Campañas';

  @override
  String get custom_list_tile_redeem_points_title_text =>
      '¡Premios que puedes redimir!';

  @override
  String get custom_list_tile_redeem_points_dialog_text =>
      '¿Estás seguro de redimir tus puntos por este premio?';

  @override
  String get custom_dialog_start_route_error_validation_text =>
      'Todos los campos son obligatorios';

  @override
  String get trip_transport_menu_no_route_title_text =>
      'No existe una vía señalizada para este tipo de vehículo en tu ciudad. Pero podemos indicarte otra alternativa.';

  @override
  String get trip_transport_menu_show_map_text => 'Ver mapa';

  @override
  String get trip_transport_menu_show_trip_information_text =>
      'Ver información de viaje';

  @override
  String get startingPoint => 'Origen';

  @override
  String get destination => 'Destino';

  @override
  String get businessRoute => 'Estoy en ruta empresarial';

  @override
  String get youarealready => '¿Ya estás en la ruta';

  @override
  String get route => 'Ruta';

  @override
  String get back => 'Atras';

  @override
  String get updatedvehicle => 'Vehículo Actualizado';

  @override
  String get cancelreservation => 'Cancelar reserva';

  @override
  String get vehiclemodification => 'Modificacion del vehiculo';

  @override
  String get retry => 'Reintentar';

  @override
  String get meetingpoint => 'Punto de encuentro';

  @override
  String get detailsforyourreservation => 'Detalles de mi reserva';

  @override
  String get time => 'Tiempo';

  @override
  String get textchat => 'Chat de Texto';

  @override
  String get youareinvehicle => 'Estás en el vehiculo de';

  @override
  String get useravailable => 'No hay usuarios disponibles';

  @override
  String get notyetstarted => 'El conductor aún no inicia el viaje.';

  @override
  String get sendmessage => 'Enviar un mensaje';

  @override
  String get yearsold => 'Debes tener al menos 16 años de edad.';

  @override
  String get arrive => 'Llegada';

  @override
  String get errorEndingTrip => 'Error al finalizar el viaje';

  @override
  String get messageErrorEndingTrip =>
      'No se pudo finalizar el viaje. Inténtalo de nuevo.';

  @override
  String get withDriver => 'Estoy con el conductor';

  @override
  String get endTrip => 'Finalizar Recorrido';

  @override
  String get whereDoUWantGo => '¿A dónde quieres ir?';

  @override
  String get endTripCongrats => '¡Terminaste tu viaje!';

  @override
  String get points => 'Puntos';

  @override
  String get processingofdata => 'Tratamiento de datos personales';

  @override
  String get developby => 'Desarrollado por';

  @override
  String get tripDetails => 'Detalles del viaje';

  @override
  String get publishButton => 'Publicar';

  @override
  String get emissionsGenerated => 'Emisiones Generadas';

  @override
  String get start => 'Iniciar';

  @override
  String get startInYourLocation => 'Inicia en tu ubicación';

  @override
  String get endInLocation => 'Finaliza en ubicación';

  @override
  String get pleaseResentCode =>
      'Notamos que no terminaste el registro, por favor solicita un nuevo codigo';

  @override
  String get loadingData => 'Cargando Datos';

  @override
  String get pleaseWait => 'Por favor espere';

  @override
  String get somethingWentWrong => 'Algo salio mal, intente nuevamente';

  @override
  String get youcannotendyouride =>
      'No puedes finalizar tu viaje porque el conductor ya lo hizo.';

  @override
  String get rememberselectdriver =>
      'Recuerda seleccionar la opción Estoy con el conductor en tu próximo viaje compartido.';

  @override
  String get ok => 'Ok';

  @override
  String get version => 'Versión';

  @override
  String get myvehicles => 'Tus vehículos';

  @override
  String get choosethevehicleyouwillusetoday => 'Elige el vehículo de hoy';

  @override
  String get availableslots => 'Cupos disponibles';

  @override
  String get departuretime => 'Hora de salida';

  @override
  String get slots => 'cupos';

  @override
  String get addsanothervehicle => 'Agrega otro vehículo';

  @override
  String get vehiclemodel => 'Modelo del auto';

  @override
  String get vehiclecolor => 'Color del vehículo';

  @override
  String get licenseplate => 'Placa';

  @override
  String get vehicletype => 'Tipo de vehículo';

  @override
  String get registervehicle => 'Registrar Vehículo';

  @override
  String get emptyTextFieldPlate => 'Por favor introduzca su placa';

  @override
  String get emptyTextFieldSlots =>
      'Por favor introduzca los cupos disponibles';

  @override
  String get emptyPickerColor => 'Por favor seleccione el color del vehículo';

  @override
  String get errorAlertRegisterVehicle =>
      'La disponibilidad de su vehículo tiene que ser numérica';

  @override
  String get errorInPlate =>
      'El formato de la placa es incorrecto. Debe ser tres letras seguidas de tres números.';

  @override
  String get errorInSeats =>
      'El número de cupos disponibles debe estar entre 1 y 4.';

  @override
  String get emptyTextFieldModel => 'Por favor introduce un modelo';

  @override
  String get selectAnHour => 'Selecciona una hora';

  @override
  String get errorInSelectAnHour =>
      'Por favor, no olvidar seleccionar el número de disponibilidad.';

  @override
  String get update_vehicle_title_text => 'Actualiza tu vehículo';

  @override
  String get requests => 'Solicitudes';

  @override
  String get accepted => 'Aceptadas';

  @override
  String get rejected => 'Rechazadas';

  @override
  String get accept => 'Aceptar';

  @override
  String get reject => 'Rechazar';

  @override
  String get duration => 'Duracion';

  @override
  String get fuel => 'Combustible';

  @override
  String get carpooling => 'Vehículo compartido';

  @override
  String get requestCarpoolingTitle => '¡Tu solicitud ha sido\n';

  @override
  String get requestCarpoolingBody => 'enviada a ';

  @override
  String get distance => 'Distancia';

  @override
  String get today => 'Hoy';

  @override
  String get hours => 'Horas';

  @override
  String get youreportedremotework => 'Reportaste teletrabajo';

  @override
  String get hoursofrest => 'Horas de descanso';

  @override
  String get indicatorsforremotework => 'Indicadores de mi teletrabajo';

  @override
  String get begin => 'Empieza';

  @override
  String get finish => 'Termina';

  @override
  String get finishedyourremotework => 'Terminaste tu teletrabajo';

  @override
  String get detailsforyourremotework => 'Detalles de tu teletrabajo';

  @override
  String get activetelework => 'Ya existe un viaje en ese horario';

  @override
  String get totalhourscannot => 'El total de horas no puede ser 0.';

  @override
  String get remove => 'Eliminar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get areyousureyouwanttodeletethetrip =>
      '¿Estás seguro de eliminar el teletrabajo?';

  @override
  String get tripcancelledsuccessfully => 'Viaje cancelado exitosamente';

  @override
  String get badRequest => 'Bad Request';

  @override
  String get fotfound => 'No encontrado';

  @override
  String get servererror => 'Error del Servidor';

  @override
  String get termConditionsMessage =>
      'Appimotion Plus necesita tu ubicacion para efectos del registro, accesos y posterior uso de la misma, con el propósito y la finalidad de materializar la función de la aplicación móvil, la cual es, gestionar los viajes de los empleados de tal forma que se puedan generar estrategias de movilidad sostenible. La información de ubicación en segundo plano, será activada únicamente cuando se va a iniciar un viaje, sin importar el modo de transporte.';

  @override
  String get termConditionsMessageTitle =>
      'Uso de tu ubicacion dentro de la APP';

  @override
  String get yes => 'Si';

  @override
  String get travelhistory => 'Historial de viajes';

  @override
  String get noTravelHistory => 'No hay historial de viajes';

  @override
  String get accumulated => 'acumulados';

  @override
  String get finished => 'Finalizado';

  @override
  String get active => 'Activo';

  @override
  String get startdate => 'F.inicio';

  @override
  String get enddate => 'F.finalización';

  @override
  String get startatyourlocation => 'Inicio en tu ubicación';

  @override
  String get settings => 'Ajustes';

  @override
  String get accountprivacy => 'Cuenta y privacidad';

  @override
  String get activity => 'Actividad';

  @override
  String get recentlocations => 'Ubicaciones recientes';

  @override
  String get checklocations => 'Consulta tus ubicaciones recientes';

  @override
  String get accountinformation => 'Información de la cuenta';

  @override
  String get termsofuse => 'Condiciones de uso';

  @override
  String get privacypolicy => 'Políticas de privacidad';

  @override
  String get understandwhat =>
      'Comprende qué datos se recopilan y se usan en Appimotion+. Lee nuestros términos de uso y política de privacidad.';

  @override
  String get deleteaccount => 'Eliminar cuenta';

  @override
  String get ifyoudelete =>
      'Si eliminas tu cuenta, toda tu data almacenada se eliminará y el registro no podrá deshacerse permanentemente.';

  @override
  String get wouldyoulike => '¿Quieres eliminar tu cuenta \n de Appimotion+?';

  @override
  String get thisaction => 'Esta acción no se puede deshacer';

  @override
  String get companybus => 'Ruta Empresarial';

  @override
  String get languageoftheapp => 'Idioma de la aplicación';

  @override
  String get confirmation => 'Confirmación';

  @override
  String get areyousure =>
      '¿Está seguro de que desea eliminar su cuenta? Esta acción no se puede deshacer.';

  @override
  String get delete => 'Eliminar';

  @override
  String get profile => 'Perfil';

  @override
  String get editprofile => 'Editar Perfil';

  @override
  String get myreservations => 'Mis reservas';

  @override
  String get expiredtoken =>
      'Por seguridad, tu sesión ha expirado. Por favor vuelve a iniciar sesión para continuar.';

  @override
  String get reserve => 'Reservar';

  @override
  String get errorInReserve => 'No se pudo reservar';

  @override
  String get myrequests => 'Mis solicitudes';

  @override
  String get frequentlyaskedquestions => 'Preguntas frecuentes';

  @override
  String get logout => 'Cerrar sesión';

  @override
  String get ambassadorssubtitle =>
      'Estamos en cambio de campaña de acumulación de puntos. Próximamente podrás ver a los embajadores.';

  @override
  String get ambassadors => 'Embajadores';

  @override
  String get therearenoreservationsavailable => 'No hay reservas disponibles';

  @override
  String get notice => 'Aviso';

  @override
  String get youcannotcompletetelecommuting =>
      'Aún no puedes completar el teletrabajo.';

  @override
  String get notifications => 'Notificaciones';

  @override
  String get atthemomentyoudonthaveanypendingtrips =>
      'Por el momento no tienes ningún viaje pendiente';

  @override
  String get atpendingrequests =>
      'Por el momento no tienes solicitudes pendientes';

  @override
  String get finance => 'Finanzas';

  @override
  String get supplies => 'Insumos';

  @override
  String get male => 'Masculino';

  @override
  String get female => 'Femenino';

  @override
  String get others => 'Otros';

  @override
  String get nonbinary => 'No binario';

  @override
  String get agender => 'Agenero';

  @override
  String get save => 'Guardar';

  @override
  String get mypoints => 'Mis Puntos';

  @override
  String get accumulatedpoints => 'Puntos acumulados';

  @override
  String get myfavoritedestinations => 'Mis destinos favoritos';

  @override
  String get favoriteplacesnotfound => 'Lugares favoritos no encontrados';

  @override
  String get destinationadded => 'Destino agregado correctamente';

  @override
  String get dialogs_favorite_trip_dialog_text => 'Nombre de la ubicación';

  @override
  String get dialogs_favorite_trip_dialog_hint => 'Mi casa';

  @override
  String get technicalsupport => 'Soporte técnico';

  @override
  String get support_home_view_any_problem_text =>
      '¿Tiene algún problema que reportar?';

  @override
  String get electronicmail => 'Correo electrónico';

  @override
  String get termsandconditions => 'Términos y condiciones';

  @override
  String get dearuser => 'Apreciado Usuario';

  @override
  String get termsandconditions1 =>
      'SE RECOMIENDA AL USUARIO LEER ATENTAMENTE LOS SIGUIENTES TÉRMINOS Y CONDICIONES GENERALES DE USO. SE ENTENDERÁ QUE EL USUARIO, AL INGRESAR A APPIMOTION, ESTARÁ ACEPTANDO LOS SIGUIENTES TÉRMINOS Y CONDICIONES. ';

  @override
  String get termsandconditions2 =>
      'MEDIANTE SU ACCESO Y USO DE LOS SERVICIOS ACUERDA VINCULARSE JURÍDICAMENTE POR ESTOS TÉRMINOS Y CONDICIONES, SI USTED NO ACEPTA ESTOS TÉRMINOS Y CONDICIONES, NO PODRÁ ACCEDER O USAR LOS SERVICIOS.';

  @override
  String get termsandconditions3 =>
      'La versión 2.0 de APPIMOTION es un desarrollo tecnológico de SISTEMAS INTELIGENTES EN RED S.A.S. (en adelante “APPIMOTION” o la “Aplicación”)';

  @override
  String get termsandconditions4 =>
      'APPIMOTION es un sistema de información empresarial (Aplicativo móvil) que incentiva el uso de modos de transporte sostenibles por parte de los empleados/asociados/usuarios (en adelante “Usuario” o Usuarios”) de la organización a la que pertenece (en adelante la “Organización”) contribuyendo al mejoramiento de sus indicadores de sostenibilidad (Huella de Carbono, Huella de Equidad, Huella de Calidad de Vida y Huella Energética) y por tanto, le permite a la Organización, igualmente, tener fácil acceso a la información sobre su movilidad y su contribución a la sostenibilidad a través de una Plataforma Digital.';

  @override
  String get termsandconditions5 =>
      'Por tanto, APPIMOTION no ofrece servicios de transporte bajo ninguna circunstancia y no se hace responsable por los daños o perjuicios que se ocasionen a terceros con el uso de un modo de movilidad en particular. En ese sentido, el usuario reconoce y acepta que Appimotion es únicamente una aplicación a través de la cual, puede gestionar la realización de desplazamientos eficientes y sostenibles desde un determinado lugar de origen hasta su lugar de destino, con herramientas como, por ejemplo, el carro compartido (carpooling) que la misma aplicación permite coordinar. Por lo anterior, el uso de dicha aplicación permitirá al usuario, efectuar la gestión de sus viajes, pero en ningún momento SISTEMAS INTELIGENTES EN RED S.A.S. como titular de la aplicación ni ninguna de las empresas del Grupo ISA, se hace responsable de cualquier accidente, daño o incidente presentado durante el trayecto adoptado y en ese sentido, el usuario acepta que dicha aplicación es un medio para lograr la gestión de sus recorridos, pero no constituye ni hace parte del medio de transporte como tal. Por lo anterior, cada usuario asume su responsabilidad sobre el uso de la plataforma y cualquier incidente presentado con el medio de transporte, deberá ser reclamado ante el medio de transporte o ante el tercero correspondiente en los casos en que aplique. Por tal motivo, invitamos al usuario a actuar de manera responsable y a dar cumplimiento a la reglamentación respectiva, en relación con el modo de movilidad utilizado, entendiendo que es su decisión y responsabilidad, viajar o no, en un determinado modo de movilidad. Además, la generación de reportes que ocasione la Aplicación, sólo podrá ser utilizada por la Organización a la que pertenece, de acuerdo con sus políticas y procedimientos y no obliga a APPIMOTION en relación con la entrega de premios o incentivos asociados al uso de la aplicación.';

  @override
  String get termsandconditions6 =>
      'Los presentes Términos y Condiciones podrán ser modificados en cualquier tiempo por APPIMOTION, reservándose el derecho a actualizar, modificar o eliminar la información contenida en la Aplicación. Sin embargo, SISTEMAS INTELIGENTES EN RED S.A.S. como titular de la aplicación, dará cumplimiento a la protección de los datos personales de los usuarios, como titulares de los datos, en cumplimiento de lo establecido en la Ley 1581 de 2012 y la normatividad que la modifica, complementa o adiciona.';

  @override
  String get termsandconditions7 =>
      'Para efectos de lo anterior, el usuario podrá solicitar la actualización o modificación de sus datos, de acuerdo con la política de tratamiento de datos personales prevista en la página web https://sistemasinteligentesenred.com.co/, la cual, el usuario declara conocer y aceptar al hacer uso de la aplicación.';

  @override
  String get termsandconditions8 =>
      'Los datos del usuario serán utilizados para las finalidades derivadas del uso de la aplicación, que permitan identificarlo como usuario de esta, sus rutas de origen y destino y en general, para los fines comerciales, publicitarios, estadísticos y los que resulten necesarios para el uso de Appimotion. De esta forma, al acceder a Appimotion y aceptar los presentes términos y condiciones, el usuario así mismo autoriza el tratamiento de sus datos personales, de conformidad con lo mencionado anteriormente.';

  @override
  String get termsandconditions9 =>
      'Estos Términos y Condiciones regulan el acceso o uso que usted haga, como persona, desde cualquier ciudad de Colombia, de servicios puestos a disposición por APPIMOTION, tal como se definen más adelante';

  @override
  String get services_header => '1. SERVICIOS';

  @override
  String get services1 =>
      'APPIMOTION permite a los usuarios seleccionar entre diferentes modos de transporte de acuerdo con su destino, encontrar la ubicación en tiempo real de la ruta de la Organización a la que pertenece – si este fuere proporcionado por dicha Organización -consultar indicadores de sostenibilidad por cada modo de transporte en el trayecto a realizar e indicadores acumulados en su perfil, calcular los puntos obtenidos e incentivos de acuerdo con el programa definido por la Organización a la que pertenece – en el caso que la Organización haya diseñado el respectivo plan - compartir rutas de su vehículo particular y solicitarla, entre otras. (en adelante los “Servicios”). Para mayor detalle, las demás funcionalidades pueden ser consultadas en el Manual de Usuario.';

  @override
  String get services2 =>
      'PARA QUE ESTÉN HABILITADAS TODAS LAS FUNCIONALIDADES, EL USUARIO DEBERÁ ESTAR INSCRITO CON UN CORREO CORPORATIVO DE LA ORGANIZACIÓN QUE HAYA CONTRATADO LOS SERVICIOS DE APPIMOTION. POR LO TANTO, MIENTRAS NO SE TENGAN CONTRATADOSLOS SERVICIOS, EL USUARIO NO TENDRÁ ACCESO A LAS FUNCIONALIDADES DE LA APLICACIÓN. APPIMOTION SE RESERVA EL DERECHO DE RESTRINGIR/MODIFICAR ESTAS FUNCIONALIDADES.';

  @override
  String get services3 =>
      'Sujeto al cumplimiento de estos Términos y Condiciones, APPIMOTION otorga una licencia limitada, no exclusiva, no sub-licenciable, revocable, no transferible sobre la Aplicación para: (i) el acceso y uso de APPIMOTION en su(s) dispositivo(s) personal(es) solo en relación con su uso de los Servicios; y (ii) el acceso y uso de cualquier contenido, información y material relacionado, que pueda ponerse a disposición a través de los Servicios, en cada caso solo para su uso personal, no comercial.';

  @override
  String get services4 =>
      'APPIMOTION se reserva cualquier derecho que no haya sido expresamente otorgado en los presentes Términos y Condiciones.';

  @override
  String get services5 =>
      'Usted no podrá: (i) retirar cualquier nota de derechos de autor, marca registrada u otra nota de propiedad de cualquier parte de los Servicios; (ii) reproducir, modificar, preparar obras derivadas sobre los Servicios, distribuir, licenciar, arrendar, revender, transferir, exhibir públicamente, presentar públicamente, transmitir, retransmitir; (iii) descompilar, realizar ingeniería inversa o desmontar los Servicios, excepto como se permita por la ley aplicable; (iv) enlazar, reflejar o enmarcar cualquier parte de los Servicios; (v) causar o lanzar cualquier programa o script con el objeto de extraer, indexar, analizar o de otro modo realizar prospección de datos de cualquier parte de los Servicios o sobrecargar o bloquear indebidamente la operación y/o funcionalidad de cualquier aspecto de los Servicios; o (vi) intentar obtener un acceso no autorizado o dañar cualquier aspecto de los Servicios o sus sistemas o redes relacionados.';

  @override
  String get services6 =>
      'Ninguno de estos Términos y Condiciones ni su uso de los Servicios le transfieren u otorgan ningún derecho: (i) sobre o en relación con los Servicios, excepto en cuanto a la licencia limitada otorgada anteriormente de manera temporal; o bien (ii) a utilizar o mencionar en cualquier modo a los nombres de empresa, logotipos, nombres de producto y servicio, marcas comerciales o marcas de servicio de APPIMOTION o de sus licenciantes, para efectos comerciales.';

  @override
  String get services7 =>
      'Teniendo en cuenta que los Servicios se realizan con ocasión del sistema de información empresarial de la Organización a la que pertenece, dicha Organización podrá establecer otros términos de uso de la Aplicación, que igualmente le son vinculantes a los usuarios, por tal motivo, APPIMOTION podrá cancelar la suscripción de un usuario por solicitud de la Organización a la que pertenece, sin lugar a notificación o indemnización a favor del usuario. Sin embargo, las condiciones específicas relacionadas con el uso de la aplicación que se encuentran aquí previstas, deberán ser respetadas por la Organización y por cada usuario. Además, una vez, terminada la relación del usuario con la Organización a la que pertenece, le será terminada su licencia y, cualquier copia de la información o contenido relacionada con Appimotion, será solicitada, al USUARIO, a través de dicha Organización.';

  @override
  String get access => '2. ACCESO';

  @override
  String get user_account1 =>
      'El usuario es el único autorizado para el uso de su cuenta y, por lo tanto, es el responsable de mantener la confidencialidad de cualquier contraseña. Si el usuario tiene conocimiento de cualquier acceso no autorizado a su cuenta,intento de utilización de su contraseña o sospecha de cualquier falla, falta o problema de seguridad, por favor contactarnos inmediatamente.';

  @override
  String get user_account2 =>
      'APPIMOTION no se hace responsable por ninguna pérdida derivada del uso no autorizado de la cuenta del usuario.';

  @override
  String get user_account3 =>
      'El usuario no deberá crear ni utilizar, bajo su propia identidad o bajo la identidad de un tercero, ninguna cuenta diferente a la creada inicialmente.';

  @override
  String get user_account4 =>
      'APPIMOTION podrá, con fines de transparencia, de mejora de la veracidad de la información o de prevención o detección de fraude, establecer mecanismos para verificar la información proporcionada en el perfil del usuario o cualquier tipo de información ingresada';

  @override
  String get user_account5 =>
      'Por lo tanto, para el uso de determinados Servicios se podrán establecer condiciones o exigir determinadas conductas de los Usuarios, por ejemplo y sin limitarse, el uso de QR, la parametrización de velocidades y aceleración con estándares razonables.';

  @override
  String get user_account6 =>
      'La detección de un uso inadecuado de la Aplicación o el manipular los controles establecidos, podrá dar lugar a la cancelación de la cuenta, o a la pérdida de puntos o premios, o las consecuencias que establezca la Organización a la que pertenece el usuario, así como las consecuencias contractuales y legales establecidas por el uso inadecuado de la información y la manipulación de la herramienta.';

  @override
  String get rights_and_protection1 =>
      '3. DERECHOS DE AUTOR Y PROTECCIÓN\n MARCARIA';

  @override
  String get rights_and_protection2 =>
      'APPIMOTION pone a disposición del Usuario una serie de información accesible a través del Aplicativo.';

  @override
  String get rights_and_protection3 =>
      'Dichos materiales y documentos están regulados por la presente política y por la normatividad aplicable, los cuales se constituyen en parte por la reproducción de la información suministrada por el usuario y en parte por información procesada, elaborada y desarrollada por APPIMOTION. Sobre esta última parte, existen derechos de autor a favor de APPIMOTION.';

  @override
  String get rights_and_protection4 =>
      'Toda la información, textos, gráficas, presentación y diseño de la aplicación APPIMOTION, así como el software, los códigos fuente y en general el programa de ordenador que constituye y soporta APPIMOTION, tienen protección de Derechos de Autor de acuerdo con la legislación nacional y con normas internacionales y no podrán ser utilizados por el usuario ni la Organización a la que pertenece, sin las autorizaciones correspondientes; de lo contrario, SISTEMAS INTELIGENTES EN RED S.A.S., estará facultado para ejercer las acciones legales correspondientes que permitan el respeto y uso efectivo de esos derechos y las indemnizaciones y perjuicios a las que haya lugar.';

  @override
  String get rights_and_protection5 =>
      'Todos los signos distintivos de la APPIMOTION (marcas, logotipos, botones, combinación de colores, presentación de contenidos y su estructura, botones o banners) gozan de protección marcaria. Por lo tanto, ninguno de los elementos anteriormente mencionados podrá ser reproducidos, comunicados, distribuidos, copiados, utilizados, transmitidos, vendidos o comercializados de ningún modo, sin la previa autorización escrita de APPIMOTION o de SISTEMAS INTELIGENTES EN RED S.A.S.';

  @override
  String get rights_and_protection6 =>
      'En ningún caso debe entenderse que APPIMOTION otorga o garantiza licencias de uso de sus signos distintivos ni de derechos de autor.';

  @override
  String get rights_and_protection7 =>
      'APPIMOTION a través de la aplicación APPIMOTION ofrece la versión más actualizada de la información, de acuerdo con las diferentes fuentes que la generan. Por tal razón, APPIMOTION sugiere utilizar los contenidos de APPIMOTION como referencia general.';

  @override
  String get system_connection_header =>
      '4. FUNCIONAMIENTO Y EFECTIVIDAD\n DEL SISTEMA \nDE CONEXIÓN';

  @override
  String get system_connection1 =>
      'APPIMOTION, se reserva el derecho de hacer cambios y modificaciones de cualquier tipo y no se responsabiliza por demoras, fallas, errores, suspensiones o inconvenientes en el sistema de comunicación o conexión por el tiempo en que dure la actualización, modificación o el cambio correspondiente.';

  @override
  String get system_connection2 =>
      'Adicionalmente, el usuario es responsable de obtener el acceso a la red de datos necesaria para utilizar los Servicios y de los costos asociados al uso de dicha red de datos. En ese sentido, el usuario será quien asumirá los costos, tarifas y tasas por el acceso y uso a la red de datos para utilizar la aplicación. Por lo tanto, el usuario es responsable de adquirir y actualizar el hardware compatible o los dispositivos necesarios para acceder y utilizar los Servicios y Aplicaciones y cualquier actualización de estos.';

  @override
  String get system_connection3 =>
      'APPIMOTION no garantiza que los Servicios, o cualquier parte de estos, funcionen en cualquier hardware o dispositivo particular. Además, los Servicios podrán ser objeto de disfunciones o retrasos inherentes al uso de Internet y de las comunicaciones electrónicas con las que cuente o tenga acceso el usuario.';

  @override
  String get exclusion_of_liability_header => '5. EXCLUSIÓN DE RESPONSABILIDAD';

  @override
  String get exclusion_of_liability1 =>
      'APPIMOTION hace sus mejores esfuerzos para implementar medidas de seguridad informática, sin embargo, no se hace responsable contractual ni extracontractualmente de las consecuencias que el uso de APPIMOTION pueda acarrearle al Usuario, incluyendo, pero sin limitarse a, acciones de virus, gusanos, caballos de Troya, hackers, spywares o daños en sus equipos, alteraciones en el sistema informático, documentos electrónicos o archivos del usuario.';

  @override
  String get exclusion_of_liability2 =>
      'APPIMOTION y/o SISTEMAS INTELIGENTES EN RED S.A.S. NO SERÁN RESPONSABLES DE DAÑOS INDIRECTOS, INCLUIDOS EL LUCRO CESANTE, LA PÉRDIDA DE DATOS, LA LESIÓN PERSONAL O EL DAÑO A LA  PROPIEDAD, NI DE PERJUICIOS RELATIVOS, O EN RELACIÓN CON, O DE OTRO MODO DERIVADOS DE CUALQUIER USO DE LOS SERVICIOS.';

  @override
  String get exclusion_of_liability3 =>
      'Adicionalmente, el usuario  acuerda mantener indemne y responder frente a APPIMOTION y/o SISTEMAS INTELIGENTES EN RED S.A.S. y sus administradores, directores, empleados y contratistas por cualquier reclamación, demanda, pérdida, responsabilidad y gasto (incluidos los honorarios de abogados) que se deriven de: (i) El uso de los  servicios o bienes obtenidos a través de Appimotion por parte del usuario; (ii) El incumplimiento o violación de cualquiera de estos Términos y Condiciones; (iii) El uso de la información incluida por parte del usuario en su Contenido de Usuario al acceder o hacer uso de Appimotion.';

  @override
  String get commitments_and_obligations_header =>
      '6. COMPROMISOS Y OBLIGACIONES \nDEL USUARIO';

  @override
  String get commitments_and_obligations1 =>
      'Es compromiso y responsabilidad del usuario seguir paso a paso y de manera exacta las instrucciones, procedimientos y requisitos comunicados por APPIMOTION. De no seguirlas de manera fiel y exacta, APPIMOTION, no se hará responsable por la agilidad, resultado, respuesta, desarrollo, ni efectos de los servicios e instrucciones que se comuniquen o faciliten a través de APPIMOTION.';

  @override
  String get commitments_and_obligations2 =>
      'El Usuario debe en todo momento respetar la ley, la moral y las buenas costumbres mientras hace uso de la aplicación APPIMOTION, y por lo tanto no podrá usarse esta Aplicación ni su contenido de ningún modo para fines ilícitos, contrarios al legítimo interés de APPIMOTION, a la buena fe, contrarios a la moral o que en cualquier forma puedan limitar, vulnerar o violar derechos de terceros. Tampoco podrá el usuario realizar actos o acciones que afecten la funcionalidad de APPIMOTION, la sobrecarguen, deterioren, dañen o impidan de cualquier forma su normal funcionamiento.';

  @override
  String get commitments_and_obligations3 =>
      'El Usuario sólo podrá acceder a los contenidos de la aplicación APPIMOTION de la manera en que sea indicada y de acuerdo con las instrucciones de APPIMOTION. El usuario debe siempre respetar los derechos de propiedad intelectual (derechos de autor y propiedad industrial) haciendo uso de la información solo para fines informativos y, en ningún momento podrá el usuario hacer uso del contenido de la página cuando sus fines sean lucrativos o busquen reproducir la información o eliminarla.';

  @override
  String get shared_vehicle_header => '7. VEHÍCULO COMPARTIDO';

  @override
  String get shared_vehicle1 =>
      'APPIMOTION le permite al usuario en su condición de conductor, agregar o eliminar rutas con sus respectivas estaciones y en su condición de pasajero solicitar cupo, entre otras funcionalidades.';

  @override
  String get shared_vehicle2 =>
      'Los usuarios de esta funcionalidad, entienden que el conductor y el pasajero o los terceros, son los únicos responsables de cualquier daño a los bienes o personas que hagan uso o que formen parte del uso de los servicios de transporte empleados por estos y que estos no son responsabilidad ni de APPIMOTION-SISTEMAS INTELIGENTES EN RED S.A.S. ni de la Organización a la que pertenece el usuario. Por lo  tanto, se invita a todos los usuarios de este servicio, a que sean responsables de realizar las revisiones técnico – mecánicas, las que sean necesarias para el mantenimiento de los vehículos y a tener vigentes los seguros respectivos.';

  @override
  String get shared_vehicle3 =>
      'Ni de la Organización a la que pertenece el usuario. Por lo  tanto, se invita a todos los usuarios de este servicio, a que sean responsables de realizar las revisiones técnico – mecánicas, las que sean necesarias para el mantenimiento de los vehículos y a tener vigentes los seguros respectivos.';

  @override
  String get shared_vehicle4 =>
      'El usuario en su condición de conductor tiene la obligación de publicar los viajes en los que se tenga intención real de viajar y el usuario en su condición de pasajero, tiene la obligación correlativa, de solicitar un cupo en el que igualmente se tenga intención real de viajar.';

  @override
  String get shared_vehicle5 =>
      'Para ser usuario en cualquiera de las condiciones acá detalladas, los usuarios deberán pertenecer a la organización a la que está inscrita la Aplicación.';

  @override
  String get safety_tips =>
      'A continuación, se sugiere seguir las siguientes conductas seguras';

  @override
  String get safety_tips1 =>
      '• No realizar solicitudes de cupo en viajes con información imprecisa.';

  @override
  String get safety_tips2 => '• No viajar en estado de embriaguez.';

  @override
  String get safety_tips3 =>
      '• Respetar las normas de tránsito y límites de velocidad.';

  @override
  String get safety_tips4 => '• No viajar en un vehículo con sobrecupo.';

  @override
  String get safety_tips5 =>
      '• Reportar conductas inseguras a las autoridades inmediatamente.';

  @override
  String get safety_tips6 =>
      '• Evitar el transporte de sustancias peligrosas, inflamables y/o ilegales.';

  @override
  String get safety_tips7 =>
      '• Mantener un equipo de primeros auxilios a la mano.';

  @override
  String get safety_tips8 =>
      '• Mantener información de contacto de un familiar o amigo para casos de emergencia.';

  @override
  String get safety_tips9 => '• Tener un listado de líneas de emergencia.';

  @override
  String get cancellation_policy1 =>
      'APPIMOTION por solicitud de la Organización a la que pertenece el usuario, podrá cancelar los Servicios de los usuarios, bajo su criterio o en cualquier tiempo, por incumplimiento de los términos y condiciones acá detallados.';

  @override
  String get cancellation_policy2 =>
      'Igualmente, APPIMOTION se reserva el derecho a suspender o cancelar la cuenta del usuario, en el evento de evidenciar su utilización por parte del usuario, con fines comerciales, profesionales, con ánimo de lucro, de manera inadecuada o contraria a lo establecido en los presentes términos y condiciones, o cuando se haga uso de la misma por fuera de la Organización a la que pertenece.';

  @override
  String get relationship => '8. LA RELACIÓN ENTRE APPIMOTION\n Y EL USUARIO';

  @override
  String get relationship_with_APPIMOTION =>
      'Para todos los efectos legales, la relación entre el Usuario y APPIMOTION estará regulada por los presentes Términos y Condiciones, por aquellas comunicadas oportunamente a través de APPIMOTION al usuario o por cualquier medio y, por la normatividad colombiana que resulte aplicable.';

  @override
  String get jurisdiction_clause =>
      'APPIMOTION y el usuario se someten de manera expresa a la jurisdicción y Tribunales competentes de la ciudad de Medellín, Colombia.';

  @override
  String get international_service_clause =>
      'En el evento en que el servicio sea prestado por fuera del territorio colombiano, la normatividad aplicable y la jurisdicción competente, será acordada en cada caso entre las Partes, lo cual será definido en el contrato suscrito entre estas.';

  @override
  String get accuracy_of_information_clause =>
      'En ningún caso, APPIMOTION responde por inexactitud en la información suministrada por el usuario, ni siquiera en cuanto a la verificación sobre la correspondencia del usuario con la identidad y datos que declare.';

  @override
  String get right_to_suspend_clause =>
      'APPIMOTION se reserva el derecho a eliminar, suspender, limitar o impedir el acceso a APPIMOTION cuando surjan dificultades técnicas, o por hechos que, a su criterio, disminuyan, afecten o anulen los niveles de seguridad adoptados para el adecuado funcionamiento de dicha aplicación.';

  @override
  String get notification => '9. NOTIFICACIONES';

  @override
  String get notification_content =>
      'APPIMOTION podrá notificarle al usuario cualquier novedad, por medio de una notificación general en los Servicios o mediante un correo electrónico remitido a la dirección de correo electrónico registrado en la cuenta del usuario. El usuario podrá comunicarse con APPIMOTION, a través del siguiente correo electrónico: info@appimotion.com';

  @override
  String get tratamien =>
      '10. TRATAMIENTO DE LOS DATOS\n PERSONALES Y DE LA INFORMACIÓN\n - APPIMOTION';

  @override
  String get tratamien1 =>
      'APPIMOTION es un desarrollo tecnológico cuyo titular actual es SISTEMAS INTELIGENTES EN RED S.A.S. (en adelante “APPIMOTION” o la “Aplicación”)';

  @override
  String get tratamien2 =>
      'Para efectos del cumplimiento de la legislación de Protección de Datos de Carácter Personal y velar por garantizar un correcto uso y tratamiento de los datos personales, en virtud de lo dispuesto en la Ley 1581 de 2012 y la normatividad que la modifique, complemente o adicione, SISTEMAS INTELIGENTES EN RED S.A.S. es el Responsable y Encargado del Tratamiento de los Datos Personales de los cuales es titular el usuario. De acuerdo con lo anterior, el usuario conoce y acepta que, al acceder a los servicios de Appimotion, autoriza el tratamiento de sus datos personales, con fines estadísticos, de información, publicitarios y en general, los requeridos para el uso adecuado del servicio. Así mismo, el usuario declara conocer y aceptar la Política de Tratamiento de Datos Personales de SISTEMAS INTELIGENTES EN RED S.A.S., con la cual, manifiesta estar de acuerdo, así como también, con los presentes términos y condiciones. En dicha política el usuario podrá conocer los canales habilitados para la atención de sus consultas o reclamaciones derivadas del tratamiento de sus datos personales, así como las finalidades del tratamiento de estos, su protección y los derechos que le asisten como titular de la información.';

  @override
  String get tratamien3 =>
      'Para el caso de los clientes del servicio, que se encuentren por fuera del territorio colombiano, se aplicará la normatividad anteriormente mencionada, para dar cumplimiento en la legislación nacional al tratamiento de los datos personales de los clientes de SISTEMAS INTELIGENTES EN RED S.A.S. No obstante, LAS PARTES también definirán las condiciones particulares que resulten aplicables, respecto a la legislación del CLIENTE, lo cual, quedará establecido en el contrato suscrito entre estas. \nSu privacidad es importante, por lo tanto, tómese un momento para conocer estos términos y condiciones.';

  @override
  String get additional => '11. DATOS PERSONALES-ASPECTOS \nESPECÍFICOS.';

  @override
  String get additional_content1 =>
      'Para acceder a APPIMOTION y usar los Servicios, el usuario deberá suministrar voluntaria y libremente, sus datos ciertos, sensibles (en casos excepcionales) y/o no sensibles de identificación personal, como por ejemplo: nombres, apellidos, identificación, edad, género, teléfono, dirección física y electrónica, país, ciudad y demás datos que puedan ser utilizados en el proceso de registro de la cuenta. ';

  @override
  String get additional_content2 =>
      'Es así como, APPIMOTION podrá obtener los datos mencionados a continuación, lo cual puede variar en razón de las necesidades específicas para la recolección del dato, facilidades tecnológicas, naturaleza de los Servicios a suministrar, entre otros; información que podrá ser almacenada y/o procesada en servidores ubicados en centros de cómputo, ya sean propios o contratados con terceros, localizados en distintos países, siempre y cuando, se dé cumplimiento a los lineamientos de transmisión y transferencia de datos, bajo los parámetros establecidos legalmente.';

  @override
  String get text1 =>
      'De acuerdo con lo anterior, los datos que principalmente serán solicitados por parte del Responsable y/o Encargado de los datos, anteriormente mencionado podrán ser los siguientes, entre otros:';

  @override
  String get text2 => '• Datos Generales de Identificación del usuario.';

  @override
  String get text3 => '• Datos de Ubicación.';

  @override
  String get text4 => '• Datos de contenido socioeconómico.';

  @override
  String get text5 =>
      '• Datos sensibles: datos biométricos, incluyendo imágenes, fotografías, videos, voces y/o sonidos, huellas digitales, entre otros.';

  @override
  String get text6 =>
      '• Otros datos: IP de los usuarios, a través de cookies, información sobre transacciones y actividades relacionadas con los servicios.';

  @override
  String get text7 =>
      '• Información y datos personales recolectados a través de encuestas u otros métodos de investigación de mercado.';

  @override
  String get text8 =>
      '• Información requerida para atender solicitudes o reclamos de los usuarios o de terceros.';

  @override
  String get purpose =>
      '12. FINALIDADES PARA EL \n TRATAMIENTO DE LOS \n DATOS PERSONALES.';

  @override
  String get purpose_content1 =>
      'La información privada y/o el dato personal de los titulares del dato personal,  está destinada a ser tratada para el cumplimiento de la finalidad para la cual, el usuario proporcionó el dato personal.';

  @override
  String get purpose_content2 =>
      'Sin embargo, podemos recibir en forma automática y registrar la información, en registros de nuestro servidor desde el navegador del usuario, incluyendo su dirección IP, su nombre de equipo, el tipo y la  versión de su navegador web, direcciones de referencia, entre otros.';

  @override
  String get purpose_content3 =>
      'Puede haber circunstancias en las que es posible que tengamos que revelar información personal de nuestros titulares del dato personal, estas razones son: El empleo de otras empresas para realizar funciones en nuestro nombre, tales como el soporte y mantenimiento de la Aplicación, proporcionar servicio al Usuario, envío de correo electrónico y correspondencia, procesamiento de transacciones o funcionalidades de la Aplicación, contratación de servidores ubicados dentro o fuera del País (Colombia), requerimientos de autoridad u  otras funciones necesarias para APPIMOTION. No obstante, en tales casos, exigimos a dichos terceros, el uso adecuado de la información y su protección, conforme a lo dispuesto en la normatividad vigente.';

  @override
  String get purpose_content4 =>
      'Las obligaciones incluidas en estas prácticas sobre el cuidado o manejo que el Responsable del tratamiento de los datos, le debe dar a la información personal, no aplican cuando la información sea requerida por una entidad pública o administrativa en ejercicio de sus funciones legales o por orden judicial.';

  @override
  String get purpose_content5 =>
      'Con el uso de APPIMOTION, adicionalmente,  el usuario  autoriza al Responsable de los datos, para que estos sean tratados de acuerdo con las siguientes finalidades: cumplir con los Servicios de la Aplicación; generar reportes para la Organización a la que pertenece en relación con los Servicios de la Aplicación; determinar sus hábitos de uso de la Aplicación, tanto de sus funcionalidades (por ejemplo y sin limitarse: ubicación, canje de premios, rutas, entre otras) como de la plataforma móvil y navegador que utiliza (por ejemplo y sin limitarse: tiempo de uso de la Aplicación, el navegador o plataforma móvil que utiliza, los Servicios utilizados, consulta de la Aplicación, la dirección IP del dispositivo, información de cookies, entre otros); hacer  análisis y/o segmentación de mercado y/o estadísticos; enviar mensajes o información       con contenidos empresariales, comerciales, publicitarios, promocionales, boletines, invitaciones a eventos; ofrecimiento de productos y/o servicios, opinión sobre estos; intercambio de datos con terceros y/o proveedores; proporcionar funciones y servicios relacionados con los gustos, ubicación y preferencias de los usuarios; vincular a terceros con las actividades que realiza, como serían el compartir una noticia, evento o situación, comentarla, enviarla por correo electrónico a un tercero, señalar que es de su agrado o interés para que sus contactos/amigos la vean en las redes sociales en las que se encuentre inscrito el Usuario, en operaciones internas, incluidos la solución de problemas, el análisis de datos, la investigación, el desarrollo y la mejora de la Aplicación; permitir el acceso a la información y datos personales a los auditores o terceros para llevar a cabo procesos de auditoría interna o externa propios de la actividad comercial que se desarrolla; y en general, enviar información relativa a APPIMOTION y/o con APPIMOTION. En especial, nos estaremos contactando con el usuario a través del correo electrónico registrado en la aplicación, por lo que este último acepta y consiente, recibir las comunicaciones por este medio, que incluyen, sin  limitarse: notificaciones de mensajes; información acerca de los Servicios, de premios, promociones vigentes y de nuevas y existentes características que se provean a través de la aplicación directa o indirectamente. Si el usuario no desea recibir cualquiera de estas comunicaciones se podrá retirar de la lista de suscripciones, pero en tal caso, no tendrá información completa sobre la aplicación.';

  @override
  String get purpose_content6 =>
      'Además, APPIMOTION utiliza sistemas de georreferenciación para la ejecución de algunos de los Servicios, así como la recopilación de la dirección IP o terminal de dispositivo móvil para efectos de identificar y recopilar información relacionada con el uso de la Aplicación, por  lo que, con el uso de APPIMOTION, queda autorizado el tratamiento de estos datos por parte del usuario, de acuerdo con las políticas de tratamiento de datos del Responsable o de los proveedores de sistemas de georreferenciación.';

  @override
  String get purpose_content7 =>
      'Adicionalmente, para preservar la integridad de nuestras bases de datos, se requiere que conservemos la información del usuario por el tiempo de existencia de la(s) sociedad(es) a las que se transfiera el patrimonio con ocasión de una reorganización   societaria, en caso de efectuarse y en todo caso, durante todo el tiempo en que el solicitante sea usuario del servicio. No obstante, el usuario podrá solicitar la revocatoria de sus datos personales, siempre y cuando, no exista un deber legal o contractual que lo obliguen a permanecer en dicha base de datos.';

  @override
  String get purpose_content8 =>
      'Finalmente, la Organización a la que pertenece el usuario, podrá suministrarnos datos que figuran en su perfil, por lo que, cualquier derecho sobre dichos datos, será validado con dicha Organización.';

  @override
  String get purpose_content9 =>
      'APPIMOTION podrá, con fines de transparencia, de mejora de la veracidad o de prevención o detección de fraude, establecer mecanismos para verificar la información proporcionada en el perfil del usuario o cualquier tipo de información ingresada por este.';

  @override
  String get knowledge_update =>
      '13.CONOCIMIENTO, ACTUALIZACIÓN Y \nRECTIFICACIÓN DE INFORMACIÓN \nPERSONAL';

  @override
  String get knowledge_update_content1 =>
      'Son derechos del titular de los datos, los previstos en la Constitución y en la ley, especialmente el derecho a conocer, actualizar, rectificar y suprimir su información personal, así como el derecho a revocar el consentimiento otorgado para el tratamiento de datos personales, siempre y cuando no exista un deber legal o contractual que obligue al usuario a permanecer en las bases de datos del Responsable y Encargado del tratamiento.';

  @override
  String get knowledge_update_content2 =>
      'Para dichas finalidades, el usuario podrá dirigirse a los canales dispuestos por APPIMOTION y en especial al correo electrónico tratamientodedatos@sier.com.co';

  @override
  String get data_rights =>
      'SISTEMAS INTELIGENTES EN RED S.A.S.es para estos efectos el Responsable y Encargado del tratamiento de los datos personales de los usuarios de Appimotion. En especial, el Usuario tiene derecho a';

  @override
  String get data_rights_content1 =>
      '• Conocer, actualizar y rectificar sus datos personales frente a los Responsables del Tratamiento o Encargados del Tratamiento. Este derecho se podrá ejercer, entre otros frente a datos parciales, inexactos, incompletos, fraccionados, que induzcan a error, o aquellos cuyo tratamiento esté expresamente prohibido o no haya sido autorizado.';

  @override
  String get data_rights_content2 =>
      '• Solicitar prueba de la autorización otorgada al Responsable del Tratamiento, de conformidad con los lineamientos  previstos en la ley. Para el caso de Appimotion, la autorización del usuario es otorgada con el acceso a la aplicación y la aceptación de los presentes términos y condiciones, lo cual acepta expresamente el usuario.';

  @override
  String get data_rights_content3 =>
      '• Ser informado por el Responsable del Tratamiento o el Encargado del Tratamiento, previa solicitud, respecto del uso que le ha dado a sus datos personales.';

  @override
  String get data_rights_content4 =>
      '• Presentar ante la Superintendencia de Industria y Comercio quejas por infracciones a lo dispuesto en la ley 1581 de 2012 y las demás normas que la modifiquen, adicionen o complementen, de acuerdo con el procedimiento establecido para el efecto.';

  @override
  String get data_rights_content5 =>
      '• Revocar la autorización y/o solicitar la supresión del dato cuando en el Tratamiento no se respeten los principios, derechos y garantías constitucionales y legales. La revocatoria y/o supresión procederá cuando no exista un deber legal o contractual de permanecer en las bases de datos del Responsable y Encargado de los datos o cuando la Superintendencia de Industria y Comercio haya determinado que, en el Tratamiento, el Responsable o Encargado han incurrido en conductas contrarias a la ley y a la Constitución;';

  @override
  String get data_rights_content6 =>
      '• Acceder en forma gratuita a sus datos personales que hayan sido objeto de Tratamiento, previa solicitud al Responsable, en los términos de la normatividad vigente que le sea aplicable.';

  @override
  String get withdrawal_process =>
      'El proceso de retiro de una base de datos, atenderá los términos legales para tal efecto, por lo que los Servicios estarán activos hasta tanto se perfeccione la solicitud respectiva dentro de los sistemas del Responsable y Encargado del tratamiento de los datos.';

  @override
  String get authorization_validity =>
      'El titular del dato personal acepta y reconoce que esta autorización estará vigente a partir del momento en que, como usuario acepte el uso de Appimotion y durante el tiempo en que SISTEMAS INTELIGENTES EN RED S.A.S. ejerza las actividades propias de su objeto social y/o hasta cuando el titular del dato solicite la revocatoria de la autorización sobre los mismos, siempre y cuando no exista un deber legal o contractual de permanecer en dicha base de datos. En todo caso, el usuario reconoce y acepta que, es necesario contar con sus datos personales para permitir el cumplimiento de las obligaciones legales y/o contractuales a cargo de SISTEMAS INTELIGENTES EN RED S.A.S., especialmente en materia contable, fiscal y tributaria, por todo el tiempo necesario para atender las disposiciones aplicables a la materia de que se trate, los aspectos administrativos, contables, fiscales, jurídicos e históricos de la información, así como en todo evento previsto en la ley.';

  @override
  String get privacy_policy_update =>
      'SISTEMAS INTELIGENTES EN RED S.A.S. podrá cambiar unilateralmente su política de privacidad y de uso de datos personales. Para efectos de lo anterior, publicará en su página web cualquier modificación sobre dicha política.';

  @override
  String get exercise => '14. EJERCICIO DE LOS DERECHOS';

  @override
  String get exercise_rights =>
      'La Ley 1581 de 2012 y la normatividad que la modifica, complementa o adiciona, pretende proporcionar a toda persona titular de los datos personales, una serie de garantías para la protección de su información de carácter personal.';

  @override
  String get exercise_rights_detail =>
      'En ese sentido, para el ejercicio de los derechos de los titulares de los datos, quienes podrán ejercerlos según los parámetros establecidos en la Ley 1581 de 2012 y la normatividad que la modifica, complementa o adiciona, son las siguientes personas: los titulares, los causahabientes, su representante o apoderado o las personas que actúen a favor de otro o para otro.';

  @override
  String get exercise_rights_detail2 =>
      'Cuando la solicitud sea formulada por persona distinta del titular y no se acredite que la misma actúa en representación de aquél, se tendrá por no presentada. Por lo anterior, dichas solicitudes deberán ir acompañadas del soporte correspondiente, que permita evidenciar la facultad otorgada por la ley o por el titular de los datos a estos terceros.';

  @override
  String get contact_information =>
      'Para consultas, reclamos, quejas o para el ejercicio de los derechos del usuario, podrá comunicarse al correo electrónico: tratamientodedatos@sier.com.co; o llamar a la línea (57) 320 10 58 o radicar su solicitud en la Carrera 64 C No. 72 – 58 Piso 3 Medellín, en horario de atención de lunes a jueves de 7:30 a.m. hasta las 5:00 p.m. y los viernes hasta las 4:30 p.m.';

  @override
  String get veracity => '15. VERACIDAD DE LA INFORMACIÓN';

  @override
  String get veracity_information =>
      'SISTEMAS INTELIGENTES EN RED S.A.S., asume que la información obtenida para el tratamiento de los datos personales del usuario, ha sido suministrada de forma voluntaria y es verídica, por lo que esta empresa no responderá por la inexactitud de la información suministrada por el usuario. Cuando el usuario utiliza APPIMOTION, acepta proveer información actualizada y completa. En el evento en que la información no sea verdadera, verídica o esté desactualizada o incompleta en cualquier aspecto, SISTEMAS INTELIGENTES EN RED S.A.S., como Responsable y Encargada del tratamiento de los datos, podrá terminar los Servicios prestados al usuario.';

  @override
  String get veracity_information2 =>
      'Las personas menores de 18 años no podrán registrarse como usuarios de APPIMOTION. Para el cumplimiento de esta condición, APPIMOTION podrá tomar las medidas necesarias y proporcionales, para garantizar lo anterior.';

  @override
  String get maintenance => '16. MANTENIMIENTOS DE LA PLATAFORMA';

  @override
  String get maintenance_information =>
      'SISTEMAS INTELIGENTES EN RED S.A.S., podrá efectuar mantenimientos en la plataforma cuando sea requerido, para el mejoramiento en el uso de esta o para atender fallas o afectaciones en su disponibilidad. En tales eventos, empleará el mejor esfuerzo para dar pronta y oportuna solución a dichas afectaciones, de tal manera que tengan el menor impacto posible para el usuario. Sin embargo, dichas situaciones no podrán ser aprovechadas por el usuario, para exigir indemnizaciones o reconocimiento económico alguno, toda vez que, estas corresponden únicamente a mantenimientos o atenciones necesarias de afectaciones presentadas en la aplicación.';

  @override
  String get compliance_with_law =>
      'En cumplimiento de la Ley 1581 de 2012 y la normatividad que la modifique, complemente o adicione, SISTEMAS INTELIGENTES EN RED S.A.S. (en adelante LA EMPRESA) ha implementado mecanismos para proteger la información de los titulares de los datos personales que reposan en sus bases de datos. Para efectos de lo anterior, al acceder al servicio prestado por la EMPRESA, los usuarios de la presente aplicación declaran conocer la Política de tratamiento de datos personales de APPIMOTION, prevista en: Política de protección de datos - Sistemas inteligentes en red (sier.com.co)';

  @override
  String get user_declaration =>
      'De acuerdo con lo anterior, el usuario, declara conocer que esta aplicación es un desarrollo tecnológico de LA EMPRESA y, acepta y autoriza a esta última, como ENCARGADA Y RESPONSABLE para efectuar el tratamiento de sus datos, con las siguientes finalidades, consignadas en sus Términos y Condiciones de Uso:';

  @override
  String get user_declaration_detail =>
      '‘’(…) cumplir con los Servicios de la Aplicación; generar reportes para la Organización a la que pertenece el usuario o titular de los datos personales (en caso de ser aplicable), en relación con los Servicios de la Aplicación; determinar los hábitos de uso de la Aplicación, tanto de sus funcionalidades como de la plataforma móvil y navegador que utiliza (por ejemplo y sin limitarse: tiempo de uso de la Aplicación, el navegador o plataforma móvil que utiliza, los Servicios utilizados, consulta de la Aplicación, la dirección IP del dispositivo, información de cookies, entre otros); hacer análisis y/o segmentación de mercado y/o estadísticos; enviar mensajes o información con contenidos empresariales, comerciales, publicitarios, promocionales, boletines, invitaciones a eventos; ofrecimiento de productos y/o servicios, opinión sobre estos; intercambio de datos con terceros y/o proveedores; proporcionar funciones y servicios relacionados con los gustos, ubicación y preferencias de los usuarios; vincular a terceros con las actividades que realiza, como serían el compartir una noticia, evento o situación, comentarla, enviarla por correo electrónico a un tercero, señalar que es de su agrado o interés para que sus contactos/amigos la conozcan en las redes sociales en las que se encuentre inscrito el Usuario, en operaciones internas, incluidos la solución de problemas, el análisis de datos, la investigación, el desarrollo y la mejora de la Aplicación; permitir el acceso a la información y datos personales a los auditores o terceros para llevar a cabo procesos de auditoría interna o externa propios de la actividad comercial que se desarrolla; y en general, enviar información relativa a APPIMOTION y/o con APPIMOTION (…)’’, así como también, efectuar la transmisión o transferencia de datos, cuando resulte necesario, en cumplimiento de los parámetros legales colombianos;';

  @override
  String get user_declaration_note =>
      'Además, APPIMOTION utiliza sistemas de georreferenciación para la ejecución de algunos de los Servicios, así como la recopilación de la dirección IP o terminal de dispositivo móvil para efectos de identificar y recopilar información relacionada con el uso de la Aplicación, por lo que, con el uso de APPIMOTION, queda autorizado el tratamiento de estos datos por parte del usuario, de acuerdo con las políticas de tratamiento de datos del Responsable o de los proveedores de sistemas de georreferenciación. Adicionalmente, para preservar la integridad de nuestras bases de datos, se requiere que conservemos la información del usuario por el tiempo de existencia de la(s) sociedad(es) o cuando resulte aplicable, a las que se transfiera el patrimonio, con ocasión de una reorganización societaria, en caso de efectuarse y en todo caso, durante todo el tiempo en que el solicitante sea usuario del servicio. No obstante, el usuario podrá solicitar la revocatoria de sus datos personales, siempre y cuando, no exista un deber legal o contractual que lo obliguen a permanecer en dicha base de datos.';

  @override
  String get user_rights =>
      'El usuario de la aplicación como titular de la información, tiene derecho a conocer, actualizar y rectificar sus datos personales y, sólo en los casos en que sea procedente, de conformidad con los lineamientos legales vigentes, a suprimirlos o revocar la autorización otorgada para su tratamiento.';

  @override
  String get user_support =>
      'Si desea presentar alguna consulta o reclamación relacionada con el tratamiento de sus datos personales, puede ingresar al portal web https://sier.com.co/contactenos/ o escribir al correo tratamientodedatos@sier.com.co . También, puede comunicarse a la línea (57) 320 10 58 o radicar su solicitud en la Carrera 64 C No. 72 – 58 Piso 3 Medellín, en horario de atención de lunes a jueves de 7:30 a.m. hasta las 5:00 p.m. y los viernes hasta las 4:30 p.m.';

  @override
  String get searchandadddestination => 'Buscar y agregar destino';

  @override
  String get searchlocation => 'Buscar y agregar destino';

  @override
  String get recentdestinations => 'Destinos recientes';

  @override
  String get searchresults => 'Resultados de búsqueda';

  @override
  String get search => 'Realizar Búsqueda';

  @override
  String get dateFormat => 'es';

  @override
  String get theuserwassuccessfullyedited =>
      'El usuario se edito correctamente';

  @override
  String get successfuledition => 'Edición exitosa';

  @override
  String get tripdeleted => 'Viaje eliminado';

  @override
  String get servicionodisponible => 'Error: Service Unavailable';

  @override
  String get thereisalreadyanactivetelecommuting =>
      'Ya hay un teletrabajo activo';

  @override
  String get close => 'Cerrar';

  @override
  String get birthdatealert =>
      'La fecha de nacimiento debe estar entre 15 y 70 años atrás.';

  @override
  String get birthdatealert2 => 'El formato de la fecha debe ser DD/MM/AAAA.';

  @override
  String get indicatorsofmyjourney => 'Indicadores de tu viaje';

  @override
  String get minutes => 'Minutos';

  @override
  String get toinvitepassengers => 'Invitar pasajeros';

  @override
  String get nextpassenger => 'Siguiente pasajero';

  @override
  String get reservations_business_route_details_title_text => 'Ruta reservada';

  @override
  String get trip_carpooling_driver_list_title_text => 'Vehículo compartido';

  @override
  String trip_carpooling_driver_list_subtitle_text(Object selectedDate) {
    return 'Rutas disponibles para el $selectedDate encuentra más rutas ingresando al filtro.';
  }

  @override
  String get trip_carpooling_driver_body_name_text => 'Sin nombre';

  @override
  String get trip_carpooling_driver_body_available_slots_text =>
      'Cupos disponibles';

  @override
  String get trip_carpooling_driver_body_departure_time_text =>
      'Hora de salida';

  @override
  String get trip_carpooling_driver_body_departure_date_text =>
      'Fecha de salida';

  @override
  String get trip_carpooling_driver_body_origin_text => 'Origen';

  @override
  String get trip_carpooling_driver_body_destination_text => 'Destino';

  @override
  String get trip_carpooling_driver_list_filter_title_text => 'Filtros';

  @override
  String get trip_carpooling_driver_list_filter_clear_text => 'Limpiar';

  @override
  String get trip_carpooling_driver_list_filter_date_text => 'Fecha';

  @override
  String get trip_carpooling_driver_list_filter_name_text =>
      'Nombre del conductor';

  @override
  String get trip_carpooling_driver_list_filter_button_apply_text => 'Aplicar';

  @override
  String get zones_controller_dialog_error_title_text => 'Zona no disponible';

  @override
  String get zones_controller_dialog_error_description_text =>
      'Lamentamos informarle que Appimotion+ no está disponible actualmente en su zona. En consecuencia, los módulos Carro compartido y Ruta empresarial serán inaccesibles.';

  @override
  String get custom_card_bus_list_view_route_text => 'Ver ruta';

  @override
  String get custom_body_card_bus_list_slots_available_text =>
      'Cupos disponibles';

  @override
  String get custom_reservation_dialog_title_text => '¡Reservaste tu ruta!';

  @override
  String get custom_reservation_dialog_subtitle_text => 'Recuerda salir a las';

  @override
  String get custom_reservation_dialog_arrive_text =>
      'Llegarás a tu destino a las';

  @override
  String get whenstartingyourtrip =>
      'Al iniciar tu viaje, compartirás datos como tu nombre y la información de tu vehículo ¿Deseas continuar?';

  @override
  String get atpendingrequeststele =>
      'Por el momento no tienes teletrabajos pendientes';

  @override
  String get registerVehicle => 'Vehículo Registrado';

  @override
  String get exception_favorite_headquarter_services =>
      'La ubicación en la que se encuentra no dispone de sedes en este momento';
}
