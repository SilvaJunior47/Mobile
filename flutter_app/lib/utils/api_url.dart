import 'package:flutter/foundation.dart'
    show kIsWeb; // Importante: Importar kIsWeb

// URL usada quando o aplicativo está rodando em um navegador (Chrome/Web)
const String apiBaseUrlWeb = "http://localhost:8080";

// URL usada quando o aplicativo está rodando em um Emulador Android
const String apiBaseUrlAndroid = "http://10.0.2.2:8080";

// Constante que será usada no resto do seu código
// Ela seleciona a URL correta com base na plataforma.
const String apiBaseUrl = kIsWeb ? apiBaseUrlWeb : apiBaseUrlAndroid;
