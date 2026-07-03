/// Mock data for RiceGuard AI prototype.
/// All data is hardcoded — no backend or database.
library;

// ──────────────────────────────────────────────
// Status types
// ──────────────────────────────────────────────
enum ScanStatus { danger, healthy, warning, neutral }

// ──────────────────────────────────────────────
// Recent Scans (HomeScreen)
// ──────────────────────────────────────────────
class RecentScan {
  final String fieldName;
  final String date;
  final String result;
  final ScanStatus status;

  const RecentScan({
    required this.fieldName,
    required this.date,
    required this.result,
    required this.status,
  });
}

const List<RecentScan> mockRecentScans = [
  RecentScan(
    fieldName: 'East Field',
    date: '24 Oct 2023',
    result: 'Rice Blast',
    status: ScanStatus.danger,
  ),
  RecentScan(
    fieldName: 'North Field',
    date: '23 Oct 2023',
    result: 'Healthy',
    status: ScanStatus.healthy,
  ),
  RecentScan(
    fieldName: 'East Field',
    date: '22 Oct 2023',
    result: 'Retake Photo',
    status: ScanStatus.neutral,
  ),
];

// ──────────────────────────────────────────────
// Scan Result (ScanResultScreen)
// ──────────────────────────────────────────────
class Prediction {
  final String label;
  final double percentage;

  const Prediction({required this.label, required this.percentage});
}

const List<Prediction> mockPredictions = [
  Prediction(label: 'Rice Blast', percentage: 92),
  Prediction(label: 'Brown Spot', percentage: 6),
  Prediction(label: 'Healthy', percentage: 2),
];

const List<String> mockRecommendedActions = [
  'Apply fungicide (Tricyclazole 75 WP) within 48 hours.',
  'Reduce nitrogen fertilizer usage.',
  'Ensure proper field drainage.',
  'Monitor neighbouring plots for spread.',
  'Consult local agricultural officer if symptoms persist.',
];

// ──────────────────────────────────────────────
// Diagnosis History (DiagnosisHistoryScreen)
// ──────────────────────────────────────────────
class DiagnosisRecord {
  final String diseaseName;
  final int confidencePercent;
  final String date;
  final String time;
  final String weather;
  final ScanStatus status;

  const DiagnosisRecord({
    required this.diseaseName,
    required this.confidencePercent,
    required this.date,
    required this.time,
    required this.weather,
    required this.status,
  });
}

const List<DiagnosisRecord> mockDiagnosisHistory = [
  DiagnosisRecord(
    diseaseName: 'Rice Blast',
    confidencePercent: 92,
    date: '24 Oct 2026',
    time: '08:30 AM',
    weather: '31°C · Cloudy',
    status: ScanStatus.danger,
  ),
  DiagnosisRecord(
    diseaseName: 'Brown Spot',
    confidencePercent: 76,
    date: '23 Oct 2026',
    time: '02:15 PM',
    weather: '29°C · Sunny',
    status: ScanStatus.warning,
  ),
  DiagnosisRecord(
    diseaseName: 'Healthy',
    confidencePercent: 95,
    date: '22 Oct 2026',
    time: '10:00 AM',
    weather: '28°C · Rain',
    status: ScanStatus.healthy,
  ),
  DiagnosisRecord(
    diseaseName: 'Retake Photo',
    confidencePercent: 48,
    date: '22 Oct 2026',
    time: '04:45 PM',
    weather: '30°C · Overcast',
    status: ScanStatus.neutral,
  ),
  DiagnosisRecord(
    diseaseName: 'Sheath Blight',
    confidencePercent: 84,
    date: '21 Oct 2026',
    time: '09:12 AM',
    weather: '27°C · Foggy',
    status: ScanStatus.danger,
  ),
];

// ──────────────────────────────────────────────
// User Profile (ProfileScreen)
// ──────────────────────────────────────────────
class UserProfile {
  final String name;
  final String location;
  final String totalArea;
  final String fields;
  final String defaultSeason;

  const UserProfile({
    required this.name,
    required this.location,
    required this.totalArea,
    required this.fields,
    required this.defaultSeason,
  });
}

const UserProfile mockUser = UserProfile(
  name: 'Nguyễn Chí Tâm',
  location: 'An Giang, Vietnam',
  totalArea: '4.5 Ha',
  fields: '3 Plots',
  defaultSeason: 'Winter-Spring',
);
