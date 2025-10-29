// Generated Dart file with sample data
class SampleData {
  static const String title = "Sample API Response";
  static const String description = "This is sample data generated when network request failed";
  static const int id = 1;
  static const bool isActive = true;
  
  static Map<String, dynamic> getJsonData() {
    return {
      "id": id,
      "title": title,
      "description": description,
      "isActive": isActive,
      "timestamp": DateTime.now().millisecondsSinceEpoch,
    };
  }
}

void main() {
  print("Sample data: ${SampleData.getJsonData()}");
}
