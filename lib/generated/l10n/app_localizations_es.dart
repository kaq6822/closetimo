// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get itemDetailTitle => 'Detalles de la prenda';

  @override
  String get editItemTitle => 'Editar prenda';

  @override
  String get reminderChannelName => 'Recordatorios del armario';

  @override
  String get reminderChannelDescription =>
      'Recordatorios de lavado, resumen semanal y prendas sin usar';

  @override
  String get errorDataSafeRetry =>
      'Tus datos están a salvo. Inténtalo de nuevo.';

  @override
  String get retry => 'Reintentar';

  @override
  String get navHome => 'Inicio';

  @override
  String get navWardrobe => 'Armario';

  @override
  String get navLaundry => 'Lavado';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String colorSwatchLabel(String color) {
    return 'Color: $color';
  }

  @override
  String get cancel => 'Cancelar';

  @override
  String get statusClean => 'Limpia';

  @override
  String get statusNeedsWash => 'Por lavar';

  @override
  String get appName => 'Closetimo';

  @override
  String get goBack => 'Atrás';

  @override
  String get addItemAction => 'Añadir prenda';

  @override
  String get wearDate => 'Fecha de uso';

  @override
  String get ok => 'Aceptar';

  @override
  String wearSheetTitle(String day) {
    return 'Uso · $day';
  }

  @override
  String wearSheetMultiHint(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Registra las $n prendas seleccionadas en la misma fecha.',
      one: 'Registra la prenda seleccionada en esta fecha.',
    );
    return '$_temp0 Puedes dejar la nota vacía.';
  }

  @override
  String get wearSheetSingleHint =>
      'Añade una nota breve si quieres, o déjala vacía.';

  @override
  String get wearNoteExample => 'p. ej., Reunión en la oficina, algo de calor';

  @override
  String logItemsButton(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Registrar $n prendas',
      one: 'Registrar $n prenda',
    );
    return '$_temp0';
  }

  @override
  String get logButton => 'Registrar';

  @override
  String get today => 'Hoy';

  @override
  String get yesterday => 'Ayer';

  @override
  String get pickDate => 'Elegir fecha';

  @override
  String get itemNotFound => 'No se encontró la prenda';

  @override
  String get photoLoadFailed =>
      'No se pudo cargar la foto. Revisa el acceso a las fotos.';

  @override
  String get photoAddFailed =>
      'No se pudieron añadir las fotos. Inténtalo de nuevo.';

  @override
  String batchCreated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n prendas añadidas.',
      one: '$n prenda añadida.',
    );
    return '$_temp0 ¿Quieres clasificarlas una a una?';
  }

  @override
  String batchCreatedPartly(int n, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n prendas añadidas.',
      one: '$n prenda añadida.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failed,
      locale: localeName,
      other: 'No se pudieron añadir $failed fotos',
      one: 'No se pudo añadir $failed foto',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get discardFormTitle => '¿Salir sin guardar?';

  @override
  String get discardFormBody => 'Se perderá lo que has escrito hasta ahora.';

  @override
  String get keepEditing => 'Seguir editando';

  @override
  String get discard => 'Salir';

  @override
  String get editFailed =>
      'No se pudieron guardar los cambios. Inténtalo de nuevo.';

  @override
  String get addFailed => 'No se pudo añadir la prenda. Inténtalo de nuevo.';

  @override
  String get itemUpdated => 'Prenda actualizada';

  @override
  String get savedAddNext => 'Guardada. Añade la siguiente prenda';

  @override
  String get itemAdded => 'Prenda añadida a tu armario';

  @override
  String get required => 'Obligatorio';

  @override
  String get nameOrPhotoHint => 'Basta con un nombre o una foto';

  @override
  String autoNameHint(String name) {
    return 'Déjalo vacío para guardar como “$name”';
  }

  @override
  String get editItemSubtitle => 'Editar prenda';

  @override
  String get newItemSubtitle => 'Nueva prenda';

  @override
  String get save => 'Guardar';

  @override
  String get addMultiplePhotos => 'Añadir varias a la vez';

  @override
  String get itemNameLabel => 'Nombre';

  @override
  String get itemNameExample => 'p. ej., Abrigo de lana beige';

  @override
  String get categoryLabel => 'Categoría';

  @override
  String get optional => 'Opcional';

  @override
  String get subTypeLabel => 'Tipo';

  @override
  String get categoryHint => '¿Aún no lo sabes? Puedes dejarla sin categoría.';

  @override
  String get colorLabel => 'Color';

  @override
  String get pickedFromPhoto =>
      'Elegido a partir de la foto. Cámbialo si no coincide';

  @override
  String get colorLimitHint => 'Hasta 3. El primero es el color principal';

  @override
  String get seasonLabel => 'Temporada';

  @override
  String get purposeLabel => 'Ocasión';

  @override
  String get brandLabel => 'Marca';

  @override
  String get brandExample => 'p. ej., ZARA';

  @override
  String get materialLabel => 'Material';

  @override
  String get patternLabel => 'Estampado';

  @override
  String get tagLabel => 'Etiquetas';

  @override
  String get tagNote => 'Lugares, ocasiones, lo que quieras';

  @override
  String get washCycleLabel => 'Frecuencia de lavado';

  @override
  String get washCycleOnHint => 'Pasa a “Por lavar” tras este número de usos.';

  @override
  String get washCycleOffHint =>
      'Ponla tú en el cesto de ropa cuando necesite un lavado.';

  @override
  String get careMethodLabel => 'Tipo de lavado';

  @override
  String get careMethodHint =>
      'Sigue siempre las instrucciones de lavado de la prenda. Si tienes dudas, déjalo sin especificar.';

  @override
  String get purchaseDate => 'Fecha de compra';

  @override
  String get saving => 'Guardando…';

  @override
  String get saveChanges => 'Guardar cambios';

  @override
  String get addItemSubmit => 'Añadir prenda';

  @override
  String get saveAndAddNext => 'Guardar y añadir otra';

  @override
  String get moreInfoOptional => 'Más detalles (opcional)';

  @override
  String get moreInfoSummary =>
      'Marca · Material · Estampado · Etiquetas · Frecuencia de lavado · Tipo de lavado · Fecha de compra';

  @override
  String get trackByWears => 'Controlar por número de usos';

  @override
  String get pickPurchaseDate => 'Elegir fecha de compra';

  @override
  String sortingPhotosProgress(int done, int total) {
    return 'Preparando fotos… $done / $total';
  }

  @override
  String get sortingPhotosHint => 'Quitando fondos y eligiendo colores';

  @override
  String get saveFailed => 'No se pudo guardar. Inténtalo de nuevo.';

  @override
  String sortedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n prendas clasificadas',
      one: '$n prenda clasificada',
    );
    return '$_temp0';
  }

  @override
  String get sortItemsTitle => 'Clasificar prendas';

  @override
  String get later => 'Más tarde';

  @override
  String get saveAndFinish => 'Guardar y terminar';

  @override
  String get saveAndNext => 'Guardar y seguir';

  @override
  String get nothingToSort => 'Nada por clasificar';

  @override
  String get goBackButton => 'Volver';

  @override
  String get allSeasons => 'Todo el año';

  @override
  String suggestedSeasons(String seasons) {
    return 'Sugerencia: $seasons';
  }

  @override
  String get takePhoto => 'Tomar una foto';

  @override
  String get chooseFromAlbum => 'Elegir del álbum';

  @override
  String get useOriginalPhoto => 'Usar la foto original';

  @override
  String get useOriginalPhotoHint => 'Muestra la foto tal cual, con su fondo';

  @override
  String get removePhoto => 'Quitar foto';

  @override
  String get changeItemPhoto => 'Cambiar la foto de la prenda';

  @override
  String get addItemPhoto => 'Añadir foto de la prenda';

  @override
  String get addPhotoHint => 'Añade una foto y elegiremos los colores';

  @override
  String get analyzingPhoto => 'Analizando foto…';

  @override
  String removeTagLabel(String tag) {
    return 'Quitar la etiqueta $tag';
  }

  @override
  String get tagExample => 'p. ej., negro, verano';

  @override
  String get addTag => 'Añadir etiqueta';

  @override
  String attachTagLabel(String tag) {
    return 'Añadir la etiqueta $tag';
  }

  @override
  String get wearCount => 'Usos';

  @override
  String get decreaseWearCount => 'Reducir el número de usos';

  @override
  String get increaseWearCount => 'Aumentar el número de usos';

  @override
  String itemUnarchived(String name) {
    return '$name vuelve a estar en tu armario';
  }

  @override
  String get unarchiveFailed =>
      'No se pudo devolver al armario. Inténtalo de nuevo.';

  @override
  String get archiveTitle => 'Prendas archivadas';

  @override
  String get archiveLoadFailed =>
      'No se pudieron cargar las prendas archivadas';

  @override
  String get archiveIntro =>
      'Las prendas archivadas no aparecen en el armario, las estadísticas de Inicio ni el cesto de ropa.\nSu historial de usos y lavados se conserva.';

  @override
  String get archiveEmpty => 'No hay prendas archivadas';

  @override
  String archivedOn(String date) {
    return 'Archivada · $date';
  }

  @override
  String totalWearsMeta(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n usos en total',
      one: '$n uso en total',
    );
    return '$_temp0';
  }

  @override
  String archiveItemSemantics(String name, String category, String meta) {
    return 'Ver $name, $category, $meta';
  }

  @override
  String unarchiveItemLabel(String name) {
    return 'Devolver al armario: $name';
  }

  @override
  String get unarchiveShort => 'Recuperar';

  @override
  String get homeLoadFailed => 'No se pudo cargar tu armario';

  @override
  String homeGreeting(String greeting) {
    return '¡$greeting!';
  }

  @override
  String get todaysWardrobe => 'Tu armario de hoy';

  @override
  String get laundryLoadFailed => 'No se pudo cargar el cesto de ropa';

  @override
  String get laundryBasket => 'Cesto de ropa';

  @override
  String itemsWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pendientes',
      one: '$n pendiente',
    );
    return '$_temp0';
  }

  @override
  String moreItems(int n) {
    return '+$n más';
  }

  @override
  String get openLaundry => 'Ver lavado ›';

  @override
  String expertTip(String tip) {
    return 'Consejo experto: $tip';
  }

  @override
  String get laundryPreviewEmpty =>
      'Tu cesto está vacío. Mantén presionada una prenda en tu armario, o ábrela y toca “Cesto de ropa”, para que aparezca aquí.';

  @override
  String sortPending(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n prendas por clasificar',
      one: '$n prenda por clasificar',
    );
    return '$_temp0';
  }

  @override
  String get sortPendingHint => 'Toca para elegir categoría, color y temporada';

  @override
  String get statTotal => 'Total';

  @override
  String get statClean => 'Limpias';

  @override
  String get statNeedsCare => 'Por lavar';

  @override
  String get logWearFailed =>
      'No se pudo registrar el uso. Inténtalo de nuevo.';

  @override
  String get noLoggableItems => 'No hay prendas para registrar';

  @override
  String loggedItemsForDay(String day, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n prendas registradas',
      one: '$n prenda registrada',
    );
    return '$_temp0 · $day';
  }

  @override
  String get undo => 'Deshacer';

  @override
  String get wearLogUndone => 'Registro de uso deshecho';

  @override
  String get itemsLoadFailed => 'No se pudieron cargar tus prendas';

  @override
  String get todayWearTitle => 'Lo que llevas hoy';

  @override
  String get todayWearEmptyHint =>
      'Añade tu ropa y registra aquí lo que te pones.';

  @override
  String get todayWearHint =>
      'Toca lo que llevas puesto y regístralo todo a la vez.';

  @override
  String get addFirstItem => 'Añade tu primera prenda';

  @override
  String get logging => 'Registrando…';

  @override
  String logTodayItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Registrar $n prendas hoy',
      one: 'Registrar $n prenda hoy',
    );
    return '$_temp0';
  }

  @override
  String get dateAndNote => 'Fecha y nota';

  @override
  String selectItemLabel(String name) {
    return 'Seleccionar $name';
  }

  @override
  String wearLoggedForDay(String day) {
    return 'Uso registrado · $day';
  }

  @override
  String get undoWearFailed =>
      'No se pudo deshacer el registro de uso. Inténtalo de nuevo.';

  @override
  String get changeWearDateFailed =>
      'No se pudo cambiar la fecha. Inténtalo de nuevo.';

  @override
  String wearDateChanged(String date) {
    return 'Nueva fecha: $date';
  }

  @override
  String get changeBasketFailed =>
      'No se pudo actualizar el cesto de ropa. Inténtalo de nuevo.';

  @override
  String get removedFromBasket => 'Prenda quitada del cesto de ropa';

  @override
  String get addedToBasket => 'Prenda añadida al cesto de ropa';

  @override
  String get editNoteFailed => 'No se pudo editar la nota. Inténtalo de nuevo.';

  @override
  String get noteEdited => 'Nota actualizada';

  @override
  String get deleteWearFailed =>
      'No se pudo eliminar el registro de uso. Inténtalo de nuevo.';

  @override
  String get wearDeleted => 'Registro de uso eliminado';

  @override
  String get archiveFailed =>
      'No se pudo archivar la prenda. Inténtalo de nuevo.';

  @override
  String get itemArchived => 'Prenda archivada. Su historial se conserva';

  @override
  String get itemBackInWardrobe => 'De vuelta en tu armario';

  @override
  String get deleteItemFailed =>
      'No se pudo eliminar la prenda. Inténtalo de nuevo.';

  @override
  String get itemDeleted => 'Prenda eliminada de tu armario';

  @override
  String get itemLoadFailed => 'No se pudo cargar la prenda';

  @override
  String get menuEdit => 'Editar';

  @override
  String get menuUnarchive => 'Devolver al armario';

  @override
  String get menuArchive => 'Archivar';

  @override
  String get menuDelete => 'Eliminar';

  @override
  String get logWear => 'Registrar uso';

  @override
  String get logWearShort => 'Registrar uso';

  @override
  String get removeFromBasketShort => 'Quitar del cesto';

  @override
  String get wearHistory => 'Historial de uso';

  @override
  String get archivedStatus => 'Archivada';

  @override
  String get archivedNotice =>
      'No aparece en el armario, las estadísticas de Inicio ni el cesto de ropa. Su historial de usos y lavados se conserva.';

  @override
  String get archiveDialogTitle => '¿Archivar esta prenda?';

  @override
  String get archiveDialogBody =>
      'No aparecerá en el armario, las estadísticas de Inicio ni el cesto de ropa.\nSe conservan su foto y su historial de usos y lavados.\nPuedes recuperarla cuando quieras desde “Prendas archivadas”.';

  @override
  String get archiveReasonOptional => 'Motivo (opcional)';

  @override
  String get archiveConfirm => 'Archivar';

  @override
  String get deleteWearTitle => '¿Eliminar este registro de uso?';

  @override
  String get deleteWearBody =>
      'También se ajustarán el número de usos y el estado de la prenda. Esta acción no se puede deshacer.';

  @override
  String get delete => 'Eliminar';

  @override
  String get deleteItemTitle => '¿Eliminar esta prenda?';

  @override
  String get deleteItemBody =>
      'Se eliminarán su foto y todo su historial de usos y lavados.\nEsta acción no se puede deshacer.\nSi quieres conservar el historial, usa “Archivar”.';

  @override
  String get editNote => 'Editar nota';

  @override
  String get editNoteSubtitle =>
      'Solo cambia la nota de este registro. El número de usos y el estado siguen igual.';

  @override
  String get editNoteExample => 'p. ej., Evento al aire libre, algo de calor';

  @override
  String get noPhotoHint => 'Sin foto · Añade una desde Editar';

  @override
  String get editDate => 'Editar fecha';

  @override
  String get deleteLog => 'Eliminar registro';

  @override
  String get historyLoadFailed => 'No se pudo cargar el historial de uso';

  @override
  String get historyEmpty => 'Aún no hay registros.';

  @override
  String get eventWashed => 'Lavado';

  @override
  String get wearLog => 'Uso';

  @override
  String get manageLog => 'Gestionar registro';

  @override
  String get wearsSinceWash => 'Usos desde el lavado';

  @override
  String wearsOfCycle(int n) {
    return ' /$n';
  }

  @override
  String washGoal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '• Objetivo: lavar tras $n usos',
      one: '• Objetivo: lavar tras $n uso',
    );
    return '$_temp0';
  }

  @override
  String get totalWears => 'Usos totales';

  @override
  String get timesSuffix => '×';

  @override
  String get lastWashed => 'Último lavado';

  @override
  String washedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n prendas lavadas',
      one: '$n prenda lavada',
    );
    return '$_temp0';
  }

  @override
  String get washFailed =>
      'No se pudieron marcar las prendas como lavadas. Inténtalo de nuevo.';

  @override
  String get laundryIntro =>
      'Prendas que pusiste en el cesto o que toca lavar.\nLávalas por color y tipo de lavado, y luego márcalas como lavadas.';

  @override
  String get washing => 'Marcando como lavadas…';

  @override
  String get markSelectedWashed => 'Marcar como lavadas';

  @override
  String laundryWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n prendas por lavar',
      one: '$n prenda por lavar',
    );
    return '$_temp0';
  }

  @override
  String get clearSelection => 'Deseleccionar todo';

  @override
  String get selectAll => 'Seleccionar todo';

  @override
  String get laundryEmpty => 'Nada que lavar.';

  @override
  String get clearGroup => 'Deseleccionar grupo';

  @override
  String get selectGroup => 'Seleccionar grupo';

  @override
  String laundryItemSemantics(
    String name,
    String category,
    String care,
    int wears,
    int cycle,
  ) {
    return 'Ver $name, $category · $care, usos: $wears/$cycle';
  }

  @override
  String get backupSubject => 'Copia de seguridad de Closetimo';

  @override
  String get backupCreating => 'Creando la copia de seguridad';

  @override
  String get backupFailed => 'No se pudo hacer la copia de seguridad';

  @override
  String get backupExportFailed => 'No se pudo exportar la copia de seguridad';

  @override
  String get backupCanceled => 'Copia de seguridad cancelada';

  @override
  String get backupExported => 'Copia de seguridad exportada';

  @override
  String backupExportedMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'No se encontraron $n fotos',
      one: 'No se encontró $n foto',
    );
    return 'Copia de seguridad exportada · $_temp0';
  }

  @override
  String get restoreCanceled => 'Restauración cancelada';

  @override
  String get backupChecking => 'Comprobando la copia de seguridad';

  @override
  String get restoreUnavailable => 'No se puede restaurar';

  @override
  String get restoring => 'Restaurando';

  @override
  String get restoreFailed => 'No se pudo restaurar';

  @override
  String restoreDone(int items, int logs) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items prendas',
      one: '$items prenda',
    );
    String _temp1 = intl.Intl.pluralLogic(
      logs,
      locale: localeName,
      other: '$logs registros',
      one: '$logs registro',
    );
    return 'Copia restaurada · $_temp0, $_temp1';
  }

  @override
  String get backupErrorFormat =>
      'No se puede leer la copia de seguridad.\nPuede estar dañada o no ser de Closetimo.';

  @override
  String get backupErrorNewer =>
      'Esta copia se creó con una versión más reciente de la app.\nActualiza la app e inténtalo de nuevo.';

  @override
  String get backupErrorVersion => 'Este formato de copia no es compatible.';

  @override
  String get backupErrorStorage =>
      'No hay suficiente espacio.\nLibera espacio e inténtalo de nuevo.';

  @override
  String get backupErrorIo =>
      'No se pudo procesar el archivo.\nInténtalo de nuevo más tarde.';

  @override
  String get backupErrorUnknown =>
      'Algo salió mal.\nInténtalo de nuevo más tarde.';

  @override
  String backupErrorDialogBody(String message) {
    return '$message\nTus datos actuales no han cambiado.';
  }

  @override
  String get restoreDialogTitle => '¿Restaurar la copia de seguridad?';

  @override
  String restoreDialogBody(
    String created,
    int items,
    int logs,
    int photos,
    int currentItems,
    int currentLogs,
  ) {
    return 'Copia: $created\nPrendas: $items · Registros: $logs · Fotos: $photos\n\nTu armario actual (prendas: $currentItems · registros: $currentLogs)\nse borrará y se reemplazará con la copia.\nEsta acción no se puede deshacer.';
  }

  @override
  String get restore => 'Restaurar';

  @override
  String get browserOpenFailed =>
      'No se pudo abrir el navegador. Inténtalo de nuevo más tarde.';

  @override
  String get settingsLoadFailed => 'No se pudieron cargar los ajustes';

  @override
  String get settingsIntro => 'Adapta la app a tu gusto.';

  @override
  String get manageItemsSection => 'Gestionar prendas';

  @override
  String get manageTags => 'Gestionar etiquetas';

  @override
  String get dataSection => 'Datos';

  @override
  String get dataSectionCaption =>
      'Las copias se guardan solo donde tú elijas (Archivos, iCloud Drive, Google Drive, etc.). Contienen las fotos de tus prendas y tu historial.';

  @override
  String get backupData => 'Hacer copia de seguridad';

  @override
  String get restoreFromBackup => 'Restaurar copia de seguridad';

  @override
  String get otherSection => 'Otros';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get appInfo => 'Versión de la app';

  @override
  String get photoAnalysisSection => 'Análisis de fotos';

  @override
  String get photoAnalysisCaptionAndroid =>
      'Las fotos se analizan solo en este dispositivo y nunca salen de él. Google ML Kit puede enviar a Google información de diagnóstico (como el modelo del dispositivo y métricas de rendimiento). Los resultados son solo sugerencias que puedes cambiar cuando quieras.';

  @override
  String get photoAnalysisCaption =>
      'Las fotos se analizan solo en este dispositivo y nunca se envían a ningún sitio. Los resultados son solo sugerencias que puedes cambiar cuando quieras.';

  @override
  String get suggestPhotoColors => 'Sugerir colores a partir de la foto';

  @override
  String get alwaysOn => 'Siempre activado';

  @override
  String get autoRemoveBackground => 'Quitar el fondo de las fotos';

  @override
  String get onDeviceAi => 'Análisis detallado con IA en el dispositivo';

  @override
  String get onDeviceAiPreparing =>
      'Análisis detallado con IA en el dispositivo (preparando el modelo)';

  @override
  String get onDeviceAiNeedsAppleIntelligence =>
      'Activa Apple Intelligence para usarlo';

  @override
  String get curatorInitial => 'T';

  @override
  String get curatorName => 'Tu perfil';

  @override
  String get curatorSinceToday => 'Acabas de empezar con Closetimo';

  @override
  String curatorMonths(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Con Closetimo desde hace $n meses',
      one: 'Con Closetimo desde hace $n mes',
    );
    return '$_temp0';
  }

  @override
  String get reminderChangeFailed =>
      'No se pudo cambiar el recordatorio. Inténtalo de nuevo.';

  @override
  String get notificationsDeniedTitle =>
      'Las notificaciones están desactivadas';

  @override
  String get notificationsDeniedBody =>
      'Permite las notificaciones de Closetimo en los ajustes del teléfono y vuelve a activar esta opción.';

  @override
  String get close => 'Cerrar';

  @override
  String get openSettings => 'Abrir ajustes';

  @override
  String get openSettingsFailed =>
      'No se pudieron abrir los ajustes del teléfono.';

  @override
  String get remindersSection => 'Recordatorios';

  @override
  String get remindersCaption =>
      'Se programan solo en este dispositivo, sin internet.';

  @override
  String get laundryReminder => 'Recordatorio de lavado';

  @override
  String get laundryReminderDescription => 'Cuando tengas prendas por lavar';

  @override
  String get weeklyReport => 'Resumen semanal del armario';

  @override
  String get weeklyReportDescription => 'Tu semana en looks, cada domingo';

  @override
  String get unwornReminder => 'Prendas sin usar';

  @override
  String unwornReminderDescription(int days) {
    return 'El primer sábado de cada mes, las prendas que llevas más de $days días sin usar';
  }

  @override
  String get reminderTime => 'Hora de los recordatorios';

  @override
  String get reminderTimeHint =>
      'Todos los recordatorios activos se envían a esta hora.';

  @override
  String get mergeTagsTitle => '¿Combinar etiquetas?';

  @override
  String mergeTagsBody(String from, int fromCount, String to, int toCount) {
    return '“$from” ($fromCount) se combinará con “$to” ($toCount). Las prendas con ambas etiquetas conservarán solo una.';
  }

  @override
  String get merge => 'Combinar';

  @override
  String get changeTagFailed =>
      'No se pudo cambiar la etiqueta. Inténtalo de nuevo.';

  @override
  String tagMerged(String tag) {
    return 'Combinada con “$tag”';
  }

  @override
  String tagRenamed(String tag) {
    return 'Nuevo nombre: “$tag”';
  }

  @override
  String deleteTagTitle(String tag) {
    return '¿Eliminar la etiqueta “$tag”?';
  }

  @override
  String deleteTagBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'La etiqueta se quitará de $n prendas.',
      one: 'La etiqueta se quitará de $n prenda.',
    );
    return '$_temp0 La ropa y su historial de uso se conservan.';
  }

  @override
  String get deleteTagConfirm => 'Eliminar';

  @override
  String get deleteTagFailed =>
      'No se pudo eliminar la etiqueta. Inténtalo de nuevo.';

  @override
  String tagDeleted(String tag) {
    return 'Etiqueta “$tag” eliminada';
  }

  @override
  String get tagsLoadFailed => 'No se pudieron cargar las etiquetas';

  @override
  String get tagManageIntro =>
      'Al cambiar el nombre de una etiqueta se actualizan todas las prendas que la tienen. Si usas un nombre existente, las dos etiquetas se combinan. Al eliminar una etiqueta se conservan tu ropa y su historial de uso.';

  @override
  String get tagsEmpty =>
      'Aún no hay etiquetas.\nAñádelas al editar una prenda o al seleccionar varias en tu armario.';

  @override
  String itemCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n prendas',
      one: '$n prenda',
    );
    return '$_temp0';
  }

  @override
  String renameTagLabel(String tag) {
    return 'Cambiar nombre de “$tag”';
  }

  @override
  String deleteTagLabel(String tag) {
    return 'Eliminar “$tag”';
  }

  @override
  String get renameTagTitle => 'Cambiar nombre de etiqueta';

  @override
  String get newName => 'Nuevo nombre';

  @override
  String get change => 'Cambiar';

  @override
  String bucketAll(String bucket) {
    return 'Todo: $bucket';
  }

  @override
  String get readyToWear => 'Listas para usar';

  @override
  String seasonItems(String season) {
    return 'Temporada: $season';
  }

  @override
  String get all => 'Todo';

  @override
  String get noTagToRemove => 'Ninguna de estas prendas tenía la etiqueta';

  @override
  String get tagAlreadyAttached => 'Todas las prendas ya la tienen';

  @override
  String tagRemovedFromItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n prendas',
      one: '$n prenda',
    );
    return 'Etiqueta “$tag” quitada de $_temp0';
  }

  @override
  String tagAddedToItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n prendas',
      one: '$n prenda',
    );
    return 'Etiqueta “$tag” añadida a $_temp0';
  }

  @override
  String editTagsForSelected(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Editar etiquetas de $n prendas',
      one: 'Editar etiquetas de $n prenda',
    );
    return '$_temp0';
  }

  @override
  String get tagsToAdd => 'Etiquetas por añadir';

  @override
  String get newTagHint => 'Nueva etiqueta (p. ej., negro, verano)';

  @override
  String get attach => 'Añadir';

  @override
  String get attachExistingTags => 'Añadir una etiqueta ya usada';

  @override
  String get detachFromSelected => 'Quitar de las prendas seleccionadas';

  @override
  String detachTagLabel(String tag, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n prendas',
      one: '$n prenda',
    );
    return 'Quitar la etiqueta $tag, $_temp0';
  }

  @override
  String get detachTagHint =>
      'Al quitar una etiqueta se conservan tu ropa y su historial de uso.';

  @override
  String processingCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Procesando $n prendas…',
      one: 'Procesando $n prenda…',
    );
    return '$_temp0';
  }

  @override
  String selectedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n seleccionadas',
      one: '$n seleccionada',
    );
    return '$_temp0';
  }

  @override
  String filterSummaryLabel(String summary) {
    return 'Filtro: $summary';
  }

  @override
  String get resetSelection => 'Desmarcar';

  @override
  String get exitSelection => 'Salir de la selección';

  @override
  String get actionFailed =>
      'No se pudo completar la acción. Inténtalo de nuevo.';

  @override
  String get logWearFailedKeepSelection =>
      'No se pudo registrar el uso. Tu selección sigue igual.';

  @override
  String skippedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: ' ($n omitidas)',
      one: ' ($n omitida)',
    );
    return '$_temp0';
  }

  @override
  String loggedItemsForDaySkipped(String day, int n, String skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n prendas registradas',
      one: '$n prenda registrada',
    );
    return '$_temp0 · $day$skipped';
  }

  @override
  String get addToBasketFailed =>
      'No se pudo añadir al cesto de ropa. Inténtalo de nuevo.';

  @override
  String get allInBasketAlready => 'Ya están todas en el cesto de ropa';

  @override
  String itemsAddedToBasket(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n prendas añadidas al cesto de ropa',
      one: '$n prenda añadida al cesto de ropa',
    );
    return '$_temp0';
  }

  @override
  String get noSearchResults => 'No hay prendas que coincidan.';

  @override
  String get wardrobeEmpty =>
      'Aún no hay prendas.\nToca + arriba para añadir la primera.';

  @override
  String get myWardrobe => 'Mi armario';

  @override
  String get wardrobeIntro =>
      'Tu colección, ordenada por limpieza y frecuencia de uso.';

  @override
  String get wardrobeLoadFailed => 'No se pudo cargar tu armario';

  @override
  String get addToBasketShort => 'Añadir al cesto';

  @override
  String get detailFilter => 'Filtros';

  @override
  String get detailFilterHint =>
      'Basta con que coincida un valor por fila, pero deben cumplirse todas las filas que uses.';

  @override
  String showItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Ver $n prendas',
      one: 'Ver $n prenda',
    );
    return '$_temp0';
  }

  @override
  String resultCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n resultados',
      one: '$n resultado',
    );
    return '$_temp0';
  }

  @override
  String get resetFilters => 'Restablecer filtros';

  @override
  String get todayWearLogged => 'Uso de hoy registrado';

  @override
  String quickActionsLabel(String name) {
    return 'Acciones rápidas para $name';
  }

  @override
  String get removeFromBasket => 'Quitar del cesto de ropa';

  @override
  String get addToBasket => 'Añadir al cesto de ropa';

  @override
  String get findByTag => 'Buscar por etiqueta';

  @override
  String get findByTagHint =>
      'Muestra prendas con cualquiera de las etiquetas elegidas. Se combina con los filtros de categoría y ocasión.';

  @override
  String get showAll => 'Ver todo';

  @override
  String applyTags(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Aplicar $n etiquetas',
      one: 'Aplicar $n etiqueta',
    );
    return '$_temp0';
  }

  @override
  String detailFilterActive(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Filtros, $n aplicados',
      one: 'Filtros, $n aplicado',
    );
    return '$_temp0';
  }

  @override
  String seasonFilterHint(String season) {
    return 'Prendas con la temporada “$season” o sin temporada definida.';
  }

  @override
  String get readyFilterHint =>
      'Prendas que aún no toca lavar y que no están en el cesto de ropa. Se basa en tus registros, así que comprueba tú su estado real.';

  @override
  String get searchHint => 'Nombre, color, marca, etiqueta';

  @override
  String get clearSearch => 'Borrar búsqueda';

  @override
  String tagFilterSingle(String tag) {
    return 'Etiqueta: $tag';
  }

  @override
  String tagFilterCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n etiquetas',
      one: '$n etiqueta',
    );
    return '$_temp0';
  }

  @override
  String get sortStatusShort => 'Estado';

  @override
  String get sortRecentShort => 'Uso reciente';

  @override
  String get sortMostWornShort => 'Más usadas';

  @override
  String get sortStatus => 'Orden: Estado (limpias primero)';

  @override
  String get sortRecent => 'Orden: Uso reciente';

  @override
  String get sortMostWorn => 'Orden: Más usadas';

  @override
  String get sortPicker => 'Elegir orden';

  @override
  String sortLabel(String sort) {
    return 'Orden: $sort';
  }

  @override
  String initFailed(String error) {
    return 'No se pudo iniciar la app.\n$error';
  }

  @override
  String get subTypeTshirt => 'Camiseta';

  @override
  String get subTypeShirt => 'Camisa o blusa';

  @override
  String get subTypeKnit => 'Suéter';

  @override
  String get subTypeSweatshirt => 'Sudadera';

  @override
  String get subTypeHoodie => 'Sudadera con capucha';

  @override
  String get subTypeSleeveless => 'Top sin mangas';

  @override
  String get subTypePolo => 'Polo';

  @override
  String get subTypeJeans => 'Jeans';

  @override
  String get subTypeSlacks => 'Pantalón de vestir';

  @override
  String get subTypeCottonPants => 'Chinos';

  @override
  String get subTypeShorts => 'Shorts';

  @override
  String get subTypeSkirt => 'Falda';

  @override
  String get subTypeJogger => 'Joggers';

  @override
  String get subTypeLeggings => 'Leggings';

  @override
  String get subTypeCoat => 'Abrigo';

  @override
  String get subTypePadding => 'Chaqueta acolchada';

  @override
  String get subTypeJacket => 'Chaqueta';

  @override
  String get subTypeBlazer => 'Blazer';

  @override
  String get subTypeJumper => 'Chaqueta casual';

  @override
  String get subTypeCardigan => 'Cárdigan';

  @override
  String get subTypeVest => 'Chaleco';

  @override
  String get subTypeDress => 'Vestido';

  @override
  String get subTypeJumpsuit => 'Mono o enterizo';

  @override
  String get subTypeSneakers => 'Zapatillas o tenis';

  @override
  String get subTypeDressShoes => 'Zapatos de vestir';

  @override
  String get subTypeBoots => 'Botas';

  @override
  String get subTypeSandals => 'Sandalias';

  @override
  String get subTypeLoafers => 'Mocasines';

  @override
  String get subTypeBackpack => 'Mochila';

  @override
  String get subTypeShoulderBag => 'Bolso de hombro';

  @override
  String get subTypeToteBag => 'Bolso tote';

  @override
  String get subTypeCrossBag => 'Bolso cruzado';

  @override
  String get subTypeClutch => 'Bolso de mano';

  @override
  String get subTypeHat => 'Sombrero o gorra';

  @override
  String get subTypeScarf => 'Bufanda o pañuelo';

  @override
  String get subTypeBelt => 'Cinturón';

  @override
  String get subTypeGloves => 'Guantes';

  @override
  String get subTypeSocks => 'Calcetines';

  @override
  String get subTypeJewelry => 'Joyas';

  @override
  String get subTypeWatch => 'Reloj';

  @override
  String get subTypeEyewear => 'Gafas o lentes';

  @override
  String get subTypeTie => 'Corbata';

  @override
  String get colorBlack => 'Negro';

  @override
  String get colorWhite => 'Blanco';

  @override
  String get colorGray => 'Gris';

  @override
  String get colorIvory => 'Marfil';

  @override
  String get colorBeige => 'Beige';

  @override
  String get colorCamel => 'Camel';

  @override
  String get colorBrown => 'Marrón';

  @override
  String get colorNavy => 'Azul marino';

  @override
  String get colorBlue => 'Azul';

  @override
  String get colorSkyblue => 'Celeste';

  @override
  String get colorDenim => 'Denim';

  @override
  String get colorGreen => 'Verde';

  @override
  String get colorKhaki => 'Verde oliva';

  @override
  String get colorRed => 'Rojo';

  @override
  String get colorBurgundy => 'Burdeos';

  @override
  String get colorPink => 'Rosa';

  @override
  String get colorPurple => 'Morado';

  @override
  String get colorYellow => 'Amarillo';

  @override
  String get colorOrange => 'Naranja';

  @override
  String get materialCotton => 'Algodón';

  @override
  String get materialWool => 'Lana o punto';

  @override
  String get materialCashmere => 'Cachemira';

  @override
  String get materialDenim => 'Denim';

  @override
  String get materialLeather => 'Cuero';

  @override
  String get materialLinen => 'Lino';

  @override
  String get materialSilk => 'Seda';

  @override
  String get materialSynthetic => 'Técnico o sintético';

  @override
  String get patternSolid => 'Liso';

  @override
  String get patternStripe => 'Rayas';

  @override
  String get patternCheck => 'Cuadros';

  @override
  String get patternDot => 'Lunares';

  @override
  String get patternGraphic => 'Gráfico o logo';

  @override
  String get patternFloral => 'Flores';

  @override
  String get categoryOuter => 'Abrigos y chaquetas';

  @override
  String get categoryTop => 'Partes de arriba';

  @override
  String get categoryBottom => 'Partes de abajo';

  @override
  String get categoryOnepiece => 'Vestidos';

  @override
  String get categoryShoes => 'Calzado';

  @override
  String get categoryBag => 'Bolsos';

  @override
  String get categoryAccessory => 'Accesorios';

  @override
  String get categoryActivewear => 'Ropa deportiva';

  @override
  String get categoryEtc => 'Otros';

  @override
  String get categoryUncategorized => 'Sin categoría';

  @override
  String get bucketOthers => 'Resto de prendas';

  @override
  String get seasonSpring => 'Primavera';

  @override
  String get seasonSummer => 'Verano';

  @override
  String get seasonAutumn => 'Otoño';

  @override
  String get seasonWinter => 'Invierno';

  @override
  String get archiveReasonNone => 'Sin motivo';

  @override
  String get archiveReasonSeasonal => 'Fuera de temporada';

  @override
  String get archiveReasonNoLongerOwned => 'Ya no la tengo';

  @override
  String get purposeSport => 'Deporte';

  @override
  String get purposeDaily => 'Diario';

  @override
  String get purposeWork => 'Trabajo';

  @override
  String get purposeOuting => 'Salidas';

  @override
  String get purposeFormal => 'Formal';

  @override
  String get purposeTravel => 'Viaje';

  @override
  String get purposeHome => 'En casa';

  @override
  String get careDryClean => 'Lavado en seco';

  @override
  String get careMachine => 'Lavado a máquina';

  @override
  String get careHandWash => 'Lavado a mano';

  @override
  String get careUnspecified => 'Sin especificar';

  @override
  String get washGroupHandCare => 'A mano o en seco';

  @override
  String get washGroupDenim => 'Denim';

  @override
  String get washGroupLight => 'Blancos y claros';

  @override
  String get washGroupDark => 'Oscuros y de color';

  @override
  String get washGroupUnsorted => 'Sin color definido';

  @override
  String get untitledItem => 'Prenda sin nombre';

  @override
  String get autoNameGenericItem => 'Prenda';

  @override
  String autoNameColorKind(String color, String kind) {
    return '$kind · $color';
  }

  @override
  String get greetingMorning => 'Buenos días';

  @override
  String get greetingAfternoon => 'Buenas tardes';

  @override
  String get greetingEvening => 'Buenas noches';

  @override
  String daysAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'hace $n días',
      one: 'hace $n día',
    );
    return '$_temp0';
  }

  @override
  String get reminderLaundryTitle => 'Toca lavar ropa';

  @override
  String reminderLaundryBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n prendas están pendientes de lavar.',
      one: '$n prenda está pendiente de lavar.',
    );
    return '$_temp0';
  }

  @override
  String get reminderWeeklyTitle => 'Tu resumen semanal del armario';

  @override
  String get reminderWeeklyEmptyBody =>
      'Aún no hay registros esta semana. Empieza con lo que llevas hoy.';

  @override
  String reminderWeeklyBody(int items, int wears) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items prendas',
      one: '$items prenda',
    );
    String _temp1 = intl.Intl.pluralLogic(
      wears,
      locale: localeName,
      other: '$wears usos',
      one: '$wears uso',
    );
    return 'Esta semana usaste $_temp0, con $_temp1 en total.';
  }

  @override
  String get reminderUnwornTitle => 'Hay ropa esperándote';

  @override
  String reminderUnwornBody(int days, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n prendas llevan',
      one: '$n prenda lleva',
    );
    return '$_temp0 más de $days días sin usarse. ¿Y si echas un vistazo?';
  }

  @override
  String filterOr(String a, String b) {
    return '$a o $b';
  }

  @override
  String filterColors(String values) {
    return 'Color: $values';
  }

  @override
  String filterSeasons(String values) {
    return 'Temporada: $values';
  }

  @override
  String filterPurpose(String value) {
    return 'Ocasión: $value';
  }

  @override
  String filterTags(String values) {
    return 'Etiquetas: $values';
  }

  @override
  String filterQuery(String query) {
    return 'Búsqueda “$query”';
  }

  @override
  String get iosCameraUsage =>
      'Closetimo usa la cámara para fotografiar tu ropa y añadirla a tu armario. Las fotos se guardan solo en este dispositivo.';

  @override
  String get iosPhotoLibraryUsage =>
      'Closetimo necesita acceso a tus fotos para que puedas añadir imágenes de tu ropa a tu armario. Las fotos que elijas se guardan solo en este dispositivo.';

  @override
  String get nameKeywordsSubTypes =>
      'tshirt=camiseta,camisetas,playera,playeras,remera,remeras,t-shirt;shirt=camisa,camisas,blusa,blusas;knit=suéter,suéteres,sueter,jersey,jerséis,pulóver,cuello alto;sweatshirt=sudadera,sudaderas;hoodie=hoodie,sudadera con capucha,sudaderas con capucha;sleeveless=sin mangas,camiseta sin mangas,blusa sin mangas,top,camiseta de tirantes,blusa de tirantes;polo=polo,polos,camiseta polo,camisa polo,playera polo;jeans=jeans,jean,vaquero,vaqueros,tejanos,pantalón vaquero,pantalones vaqueros,pantalón de mezclilla,pantalones de mezclilla;slacks=pantalón,pantalon,pantalones,pantalón de vestir,pantalones de vestir,pantalón de traje;cotton_pants=chino,chinos,pantalón chino,pantalones chinos,pantalón de algodón;shorts=short,shorts,pantalón corto,pantalones cortos,bermuda,bermudas;skirt=falda,faldas,minifalda,minifaldas,pollera;jogger=jogger,joggers,pants,pantalón de chándal,pantalones de chándal,pantalón deportivo,pantalones deportivos;leggings=leggings,legging,mallas;coat=abrigo,abrigos,gabardina,gabardinas,trench;padding=plumífero,plumíferos,plumas,abrigo de plumas,chaqueta de plumas,parka,parkas,anorak,chaqueta acolchada,chamarra acolchada;jacket=chaqueta,chaquetas,chamarra,chamarras,campera,cortavientos,rompevientos;blazer=blazer,blazers,americana,saco;jumper=cazadora,cazadoras,bomber,chaqueta bomber,chamarra bomber;cardigan=cárdigan,cardigan,cárdigans,rebeca;vest=chaleco,chalecos;dress=vestido,vestidos;jumpsuit=mono,monos,enterizo,enterizos,jumpsuit,overol,peto;sneakers=zapatilla,zapatillas,tenis,deportivas,zapatos deportivos,sneakers;dress_shoes=zapato,zapatos,zapatos de vestir,zapato de vestir,tacones,zapatos de tacón,oxford;boots=bota,botas,botín,botines;sandals=sandalia,sandalias,chanclas,chancletas;loafers=mocasín,mocasines;backpack=mochila,mochilas;shoulder_bag=bolso,bolsos,bolsa,bolsas,bolso de hombro,bolsa de hombro;tote_bag=tote,tote bag,bolso tote,bolsa tote,bolsa de tela;cross_bag=bandolera,bandoleras,bolso cruzado,bolsa cruzada,riñonera;clutch=clutch,cartera de mano,bolso de mano;hat=sombrero,sombreros,gorra,gorras,gorro,gorros,boina;scarf=bufanda,bufandas,pañuelo,pañuelos,fular;belt=cinturón,cinturon,cinturones;gloves=guante,guantes;socks=calcetín,calcetin,calcetines,medias;jewelry=joya,joyas,joyería,collar,collares,anillo,anillos,pulsera,pulseras,pendientes,aretes;watch=reloj,relojes;eyewear=gafas,gafas de sol,lentes,lentes de sol,anteojos;tie=corbata,corbatas,pajarita';

  @override
  String get nameKeywordsColors =>
      'black=negro,negra,negros,negras;white=blanco,blanca,blancos,blancas;gray=gris,grises,antracita;ivory=marfil,crudo,cruda,crema;beige=beige,beis,arena;camel=camel,camello;brown=marrón,marron,marrones,café,chocolate;navy=azul marino,marino;blue=azul,azules,cobalto;skyblue=celeste,celestes,azul claro,azul cielo;denim=denim,azul vaquero;green=verde,verdes;khaki=caqui,kaki,oliva,verde oliva,verde militar;red=rojo,roja,rojos,rojas;burgundy=burdeos,granate,vino,borgoña,guinda;pink=rosa,rosas,rosado,rosada,fucsia;purple=morado,morada,morados,moradas,violeta,púrpura,lila,lavanda;yellow=amarillo,amarilla,amarillos,amarillas,mostaza;orange=naranja,naranjas,anaranjado,anaranjada';

  @override
  String get nameKeywordsMaterials =>
      'cotton=algodón,algodon;wool=lana,merino,punto;cashmere=cachemira,cachemir,cashmere;denim=denim,mezclilla,vaquera,vaquero,vaqueros,tejanos;leather=cuero,piel,ante,gamuza;linen=lino;silk=seda,satén,satín;synthetic=sintético,sintética,nailon,nylon,poliéster,forro polar,poliamida,elastano,viscosa,acrílico,gore-tex';

  @override
  String get nameKeywordsPatterns =>
      'solid=liso,lisa,lisos,lisas;stripe=rayas,a rayas,rayado,rayada;check=cuadros,a cuadros,escocés,escocesa,vichy,tartán;dot=lunares,puntos;graphic=estampado,estampada,gráfico,gráfica,logo;floral=flores,floral,florales,floreado,floreada';

  @override
  String get laundryTip1 =>
      'Lava el lino con agua fría para proteger sus fibras naturales.';

  @override
  String get laundryTip2 =>
      'Lava a mano las prendas de cachemira y sécalas extendidas a la sombra.';

  @override
  String get laundryTip3 =>
      'Dales la vuelta a las prendas de denim y lávalas con agua fría para que tarden más en desteñirse.';

  @override
  String get laundryTip4 =>
      'Para las blusas de seda, lo más seguro es lavarlas a mano con un detergente suave.';

  @override
  String get laundryTip5 =>
      'Separa la ropa oscura por colores y lávala aparte la primera vez.';

  @override
  String get laundryTip6 =>
      'Al final de la temporada, lleva los abrigos de lana a la tintorería y guárdalos en un lugar ventilado.';

  @override
  String get laundryTip7 =>
      'Secar las camisetas blancas un rato al sol puede ayudar a mantenerlas blancas.';

  @override
  String get laundryTip8 =>
      'Lava aparte los tejidos gruesos, como toallas y ropa de cama, para reducir la fricción.';

  @override
  String get laundryTip9 =>
      'Un centrifugado algo más corto cuida mejor tu ropa.';

  @override
  String get laundryTip10 =>
      'Ventila la ropa 30 minutos antes de guardarla para que no se impregne de olores.';
}
