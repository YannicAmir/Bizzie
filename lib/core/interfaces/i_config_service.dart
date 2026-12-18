import 'package:bizzie/core/data/dtos/company_tabs_config.dart';
import 'package:bizzie/core/data/dtos/fmp_config.dart';
import 'package:bizzie/core/data/dtos/onboarding_skip_config.dart';

abstract class IConfigService {
  CompanyTabsConfig get freeUsersCompanyTabsConfig;
  CompanyTabsConfig get paidUsersCompanyTabsConfig;
  String get geminiModelName;
  String get securityWatcherMail;
  List<String> get stockMarketSectors;
  Map<String, String> get sectorDescriptions;
  FmpConfig get fmpConfig;
  OnboardingSkipConfig get onboardingSkipConfig;
  String get frankfurterBaseUrl;
  String get bizzieChatBaseUrl;
  bool get bizzieChatEnabled;
  bool get showWatchlistPrice;
  bool get showStockNews;
  String get privacyPolicyUrl;
  String get termsOfServiceUrl;
  String get minAppVersion;
  String get appStoreLink;
  String get playStoreLink;
  bool get maintenanceMode;
  bool get bypassTalsec;
  bool get forceImmediateFetch;
  int get freePlanHistoryCount;
  int get reviewPromptEventCount;
  String get aiSummaryButtonLabel;
  List<String> get aiReportsTabFilingOrder;
  List<String> get subscriptionFeatureHighlights;
  DateTime get lastFetchTime;

  String getString(String key);
  bool getBool(String key);
  int getInt(String key);
  double getDouble(String key);

  Future<bool> fetchAndActivate();
  Future<bool> activate();
  Stream<void> get onConfigUpdated;
}
