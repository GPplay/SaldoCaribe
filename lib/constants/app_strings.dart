class AppStrings {
  // Home Screen
  static const String appName = 'TransSaldo';
  static const String homeTitle = 'Escanea tu tarjeta y consulta tu saldo de forma segura.';
  static const String scanCard = 'Escanear tarjeta';
  static const String enterNumber = 'Ingresar número';
  static const String privacyNote = 'Tus datos no se almacenan';
  
  // Scan Screen
  static const String scanTitle = 'Escanear Tarjeta';
  static const String ocrMode = 'OCR';
  static const String barcodeMode = 'Código de Barras';
  static const String confirmNumber = 'Confirmar Número';
  static const String detectedNumber = 'Número detectado:';
  static const String confirm = 'Confirmar';
  static const String cancel = 'Cancelar';
  
  // Manual Entry Screen
  static const String manualTitle = 'Ingreso Manual';
  static const String externalNumber = 'Número Externo';
  static const String internalNumber = 'Número Interno';
  static const String queryType = 'Tipo de Consulta';
  static const String numberOfDays = 'Número de Días';
  static const String queryLevel = 'Nivel de Consulta';
  static const String consult = 'Consultar';
  static const String externalNumberHint = 'Ingresa 8-20 dígitos';
  
  // Results Screen
  static const String resultsTitle = 'Resultado';
  static const String balance = 'Saldo';
  static const String accountStatement = 'Estado de Cuenta';
  static const String accountType = 'Tipo de Cuenta';
  static const String cardNumber = 'Número de Tarjeta';
  static const String recentTransactions = 'Transacciones Recientes';
  static const String date = 'Fecha';
  static const String transaction = 'Transacción';
  static const String station = 'Estación';
  static const String amount = 'Monto';
  static const String resultingBalance = 'Saldo Resultante';
  
  // History Screen
  static const String historyTitle = 'Historial';
  static const String clearHistory = 'Borrar historial';
  static const String noHistory = 'No hay consultas en el historial';
  
  // Privacy Screen
  static const String privacyTitle = 'Privacidad';
  static const String privacyContent = '''
TransSaldo respeta tu privacidad y seguridad:

• No almacenamos información personal
• No guardamos números de tarjeta completos
• Solo se conservan los últimos 4 dígitos si lo autorizas
• No compartimos datos con terceros
• Todas las consultas son locales y seguras

Tu información está protegida en todo momento.
''';
  
  // Settings Screen
  static const String settingsTitle = 'Ajustes';
  static const String saveLastDigits = 'Guardar últimos 4 dígitos';
  static const String ocrPreference = 'Preferencia OCR/Código de Barras';
  static const String vibration = 'Vibración';
  static const String language = 'Idioma';
  static const String spanish = 'Español';
  static const String english = 'English';
  
  // Messages
  static const String consultSuccess = 'Consulta realizada exitosamente';
  static const String numberCopied = 'Número copiado al portapapeles';
  static const String historyCleared = 'Historial borrado';
  static const String invalidNumber = 'Número inválido';
  static const String fillAllFields = 'Por favor completa todos los campos';
  static const String scanError = 'No se reconocieron los números, por favor inténtalo de nuevo';
}