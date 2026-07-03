import 'package:flutter/material.dart';

/// Lightweight localization system for RiceGuard AI.
///
/// Usage:
///   context.tr('welcomeBack')          → translated string
///   context.trWithArg('helloUser', 'Tâm')  → "Hello, Tâm 👋" or "Xin chào, Tâm 👋"
class AppLocalizations extends InheritedWidget {
  final Locale locale;

  const AppLocalizations({
    super.key,
    required this.locale,
    required super.child,
  });

  static AppLocalizations of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<AppLocalizations>()!;
  }

  /// Look up a translated string by key.
  String translate(String key) {
    final map = _localizedStrings[locale.languageCode];
    return map?[key] ?? _localizedStrings['en']![key] ?? key;
  }

  /// Translate with a single argument (replaces {arg} in the string).
  String translateWithArg(String key, String arg) {
    return translate(key).replaceAll('{arg}', arg);
  }

  @override
  bool updateShouldNotify(AppLocalizations oldWidget) {
    return locale != oldWidget.locale;
  }

  // ────────────────────────────────────────────
  // Translation maps
  // ────────────────────────────────────────────

  static const Map<String, Map<String, String>> _localizedStrings = {
    'en': _en,
    'vi': _vi,
  };

  static const Map<String, String> _en = {
    // ── App ──
    'appTitle': 'RiceGuard AI',

    // ── Bottom Navigation ──
    'navHome': 'Home',
    'navScan': 'Scan',
    'navHistory': 'History',
    'navProfile': 'Profile',

    // ── Home Screen ──
    'welcomeBack': 'Welcome back,',
    'helloUser': 'Hello, {arg} 👋',
    'scanCrop': 'Scan Crop',
    'identifyPests': 'Identify pests & diseases instantly',
    'recentScans': 'Recent Scans',
    'viewAll': 'View All',

    // ── Scan Result Screen ──
    'analysisComplete': 'Analysis Complete',
    'highConfidence': 'HIGH CONFIDENCE',
    'matchPatterns': '92% Match with existing disease patterns',
    'topPredictions': 'Top 3 Predictions',
    'recommendedActions': 'Recommended Actions',
    'saveToHistory': 'Save to History',
    'scanAnother': 'Scan Another',
    'aiDisclaimer':
        'AI results are for reference only. Consult an expert before applying chemicals.',
    'riceBlast': 'Rice Blast',
    'shareResult': 'Share result',
    'riceLeafImage': 'Rice Leaf Image',

    // ── Diagnosis History Screen ──
    'diagnosisHistory': 'Diagnosis History',
    'reviewScans': 'Review your previous rice leaf scans.',
    'all': 'All',
    'highConfidenceFilter': 'High Confidence',
    'mediumConfidence': 'Medium Confidence',
    'lowConfidence': 'Low Confidence',
    'retakePhoto': 'Retake Photo',
    'noRecords': 'No records match this filter.',
    'profileTooltip': 'Profile',

    // ── Profile Screen ──
    'farmDetails': 'Farm Details',
    'totalArea': 'Total Area',
    'fields': 'Fields',
    'defaultSeason': 'Default Season',
    'appSettings': 'App Settings',
    'offlineMode': 'Offline Mode (TFLite)',
    'analyzeOffline': 'Analyze without internet',
    'languageSelection': 'Language',
    'current': 'Current',
    'modelVersion': 'Model Version',
    'latest': 'LATEST',
    'logOut': 'Log Out',
    'poweredBy': 'Powered by IRRI Agricultural Intelligence Data',
    'settingsTooltip': 'Settings',
    'selectLanguage': 'Select Language',

    // ── Camera Scan Screen ──
    'alignLeaf': 'Align the diseased leaf within the frame.',
    'cameraNotAvailable': 'Camera not available',
    'startingCamera': 'Starting camera…',
    'tipText': 'Use clear light and focus on one leaf.',
    'gallery': 'Gallery',
    'flash': 'Flash',
    'photoCaptured': 'Photo captured. Analysis will be added later.',
    'photoError': 'Failed to capture photo',
    'galleryLater': 'Gallery picker will be added later.',

    // ── Weather Card ──
    'refreshWeather': 'Refresh weather',
  };

  static const Map<String, String> _vi = {
    // ── App ──
    'appTitle': 'RiceGuard AI',

    // ── Bottom Navigation ──
    'navHome': 'Trang chủ',
    'navScan': 'Quét',
    'navHistory': 'Lịch sử',
    'navProfile': 'Hồ sơ',

    // ── Home Screen ──
    'welcomeBack': 'Chào mừng trở lại,',
    'helloUser': 'Xin chào, {arg} 👋',
    'scanCrop': 'Quét lá lúa',
    'identifyPests': 'Nhận diện sâu bệnh tức thì',
    'recentScans': 'Lần quét gần đây',
    'viewAll': 'Xem tất cả',

    // ── Scan Result Screen ──
    'analysisComplete': 'Phân tích hoàn tất',
    'highConfidence': 'ĐỘ TIN CẬY CAO',
    'matchPatterns': 'Khớp 92% với mẫu bệnh đã học',
    'topPredictions': '3 khả năng cao nhất',
    'recommendedActions': 'Khuyến nghị xử lý',
    'saveToHistory': 'Lưu vào lịch sử',
    'scanAnother': 'Quét ảnh khác',
    'aiDisclaimer':
        'Kết quả AI chỉ mang tính tham khảo. Hãy tham khảo chuyên gia trước khi sử dụng hóa chất.',
    'riceBlast': 'Bệnh đạo ôn',
    'shareResult': 'Chia sẻ kết quả',
    'riceLeafImage': 'Ảnh lá lúa',

    // ── Diagnosis History Screen ──
    'diagnosisHistory': 'Lịch sử chẩn đoán',
    'reviewScans': 'Xem lại các lần quét lá lúa trước đây.',
    'all': 'Tất cả',
    'highConfidenceFilter': 'Độ tin cậy cao',
    'mediumConfidence': 'Độ tin cậy trung bình',
    'lowConfidence': 'Độ tin cậy thấp',
    'retakePhoto': 'Chụp lại ảnh',
    'noRecords': 'Không có bản ghi phù hợp với bộ lọc này.',
    'profileTooltip': 'Hồ sơ',

    // ── Profile Screen ──
    'farmDetails': 'Thông tin nông trại',
    'totalArea': 'Tổng diện tích',
    'fields': 'Số ruộng',
    'defaultSeason': 'Mùa vụ mặc định',
    'appSettings': 'Cài đặt ứng dụng',
    'offlineMode': 'Chế độ ngoại tuyến (TFLite)',
    'analyzeOffline': 'Phân tích không cần internet',
    'languageSelection': 'Chọn ngôn ngữ',
    'current': 'Hiện tại',
    'modelVersion': 'Phiên bản mô hình',
    'latest': 'MỚI NHẤT',
    'logOut': 'Đăng xuất',
    'poweredBy': 'Được hỗ trợ bởi Dữ liệu Nông nghiệp Thông minh IRRI',
    'settingsTooltip': 'Cài đặt',
    'selectLanguage': 'Chọn ngôn ngữ',

    // ── Camera Scan Screen ──
    'alignLeaf': 'Căn chỉnh lá bệnh trong khung hình.',
    'cameraNotAvailable': 'Camera không khả dụng',
    'startingCamera': 'Đang khởi động camera…',
    'tipText': 'Sử dụng ánh sáng rõ và tập trung vào một lá.',
    'gallery': 'Thư viện',
    'flash': 'Đèn flash',
    'photoCaptured': 'Đã chụp ảnh. Phân tích sẽ được thêm sau.',
    'photoError': 'Không thể chụp ảnh',
    'galleryLater': 'Chọn ảnh từ thư viện sẽ được thêm sau.',

    // ── Weather Card ──
    'refreshWeather': 'Làm mới thời tiết',
  };
}

/// Extension for convenient access: context.tr('key')
extension LocalizationExtension on BuildContext {
  String tr(String key) => AppLocalizations.of(this).translate(key);
  String trArg(String key, String arg) =>
      AppLocalizations.of(this).translateWithArg(key, arg);
}
