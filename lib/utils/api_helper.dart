class ApiHelper {
  static String getToken() {
    return " ";
  }

  static Map<String, String> getHeaders() {
    return {"Authorization": getToken(), "Content-Type": "application/json"};
  }
}
