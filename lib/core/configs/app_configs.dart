import '../model/api_url.dart';
import '../utils/url_type.dart';

class AppConfig {
  static final UrlType _urlType = UrlType.TEST_V9;

  static APIUrl baseUrls() {
    switch (_urlType) {
      case UrlType.TEST_V9:
        return _testMySql164;
      default:
        throw Exception("Unknown URL Type");
    }
  }

  static final APIUrl _testMySql164 = APIUrl(
    baseUrl: "https://salesforceapptest.banglalink.net/SfaAppApi/api/",
    kpiUrl: "https://salesforceapptest.banglalink.net/salesForce30KpiApi/api/",
    lmsUrl: "https://salesforceapptest.banglalink.net/SfaAppApi/api/",
    ebUrl: "https://salesforceapptest.banglalink.net/salesForceAppEbApi/api/",
    pdfUrl:
        "https://salesforceapptest.banglalink.net/blsalesforceapp/UserFiles/TrainingContent/",
    surveyBaseUrl: "https://salesforceapptest.banglalink.net/SFA_MYSQL_WEB",
    notificationUrl:
        "https://salesforceapptest.banglalink.net/blsalesforceapp/UserFiles/Notification/",
    benefitImageUrl: "https://salesforceapptest.banglalink.net/SFA_MYSQL_WEB",
  );
}
