import '../../shared_preferences_fun.dart';

const BASE_URL = "http://127.0.0.1:8000/api/";
var header = {
  'Accept': '*/*',
  "Authorization": "${TokenStorage().token}",
  "ngrok-skip-browser-warning":"69420"
};

