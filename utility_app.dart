import 'dart:io';
import 'dart:convert';

// String Manipulation Functions
class StringUtils {
  static String concatenate(String a, String b) {
    return a + b;
  }

  static String reverse(String str) {
    return str.split('').reversed.join('');
  }

  static String toUpperCase(String str) {
    return str.toUpperCase();
  }

  static String toLowerCase(String str) {
    return str.toLowerCase();
  }
}

// Collections Management
class DataManager {
  List<String> processedStrings = [];
  Set<String> uniqueWords = {};
  Map<String, dynamic> results = {};

  void addProcessedString(String str) {
    processedStrings.add(str);
    // Add unique words
    str.split(' ').forEach((word) => uniqueWords.add(word.toLowerCase()));
  }

  void storeResult(String key, dynamic value) {
    results[key] = value;
  }

  void displayCollections() {
    print('Processed Strings: $processedStrings');
    print('Unique Words: $uniqueWords');
    print('Results Map: $results');
  }
}

// File Handling
class FileHandler {
  static Future<String> readFile(String fileName) async {
    try {
      File file = File(fileName);
      if (await file.exists()) {
        return await file.readAsString();
      } else {
        throw FileSystemException('File not found', fileName);
      }
    } catch (e) {
      print('Error reading file: $e');
      return '';
    }
  }

  static Future<void> writeFile(String fileName, String content) async {
    try {
      File file = File(fileName);
      await file.writeAsString(content);
      print('Successfully wrote to $fileName');
    } catch (e) {
      print('Error writing to file: $e');
    }
  }
}

// Date and Time Operations
class DateTimeUtils {
  static String formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')} ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}:${date.second.toString().padLeft(2, '0')}';
  }

  static Duration calculateDifference(DateTime start, DateTime end) {
    return end.difference(start);
  }

  static String logTimestamp() {
    return formatDate(DateTime.now());
  }
}

// Main Application
void main() async {
  DataManager dataManager = DataManager();

  // String Manipulation Demo
  String str1 = 'Hello';
  String str2 = ' World';
  String concatenated = StringUtils.concatenate(str1, str2);
  String reversed = StringUtils.reverse(concatenated);
  String upper = StringUtils.toUpperCase(reversed);
  String lower = StringUtils.toLowerCase(upper);

  print('String Manipulation:');
  print('Concatenated: $concatenated');
  print('Reversed: $reversed');
  print('Upper: $upper');
  print('Lower: $lower');

  // Add to collections
  dataManager.addProcessedString(concatenated);
  dataManager.addProcessedString(reversed);
  dataManager.storeResult(
      'string_ops', {'concatenated': concatenated, 'reversed': reversed});

  // File Handling Demo
  String inputFile = 'input.txt';
  String outputFile = 'output.txt';

  // Create input file with some content
  await FileHandler.writeFile(inputFile,
      'This is a sample input file.\nIt contains multiple lines.\nFor testing file operations.');

  // Read from file
  String fileContent = await FileHandler.readFile(inputFile);
  print('\nFile Content Read:');
  print(fileContent);

  // Process file content and write to output
  String processedContent = StringUtils.toUpperCase(fileContent);
  await FileHandler.writeFile(outputFile, processedContent);

  // Add file content to collections
  dataManager.addProcessedString(fileContent);
  dataManager.storeResult('file_content', fileContent);

  // Date and Time Demo
  DateTime startTime = DateTime.now();
  await Future.delayed(Duration(seconds: 1)); // Simulate some processing time
  DateTime endTime = DateTime.now();

  String formattedStart = DateTimeUtils.formatDate(startTime);
  String formattedEnd = DateTimeUtils.formatDate(endTime);
  Duration difference = DateTimeUtils.calculateDifference(startTime, endTime);

  print('\nDate and Time Operations:');
  print('Start Time: $formattedStart');
  print('End Time: $formattedEnd');
  print('Time Difference: ${difference.inMilliseconds} milliseconds');

  // Log timestamp
  String timestamp = DateTimeUtils.logTimestamp();
  dataManager.storeResult('timestamp', timestamp);
  dataManager.storeResult('processing_time', difference.inMilliseconds);

  // Display all collections
  print('\nCollections Summary:');
  dataManager.displayCollections();

  print('\nApplication completed successfully!');
}
