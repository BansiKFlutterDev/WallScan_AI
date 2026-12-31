import 'package:flutter/material.dart';

/// App localization supporting English (`en`) and Hindi (`hi`).
class AppLocalizations {
  const AppLocalizations(this.locale);

  final Locale locale;

  static const List<Locale> supportedLocales = [
    Locale('en'),
    Locale('hi'),
  ];

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static AppLocalizations of(BuildContext context) {
    final instance = Localizations.of<AppLocalizations>(
      context,
      AppLocalizations,
    );
    return instance ?? const AppLocalizations(Locale('en'));
  }

  bool get isHindi => locale.languageCode == 'hi';

  String _t(String en, String hi) => isHindi ? hi : en;

  // Language names
  String get languageLabel => _t('Language', 'भाषा');
  String get languageSubtitle => _t(
    'Choose English or Hindi for the app',
    'ऐप के लिए अंग्रेज़ी या हिंदी चुनें',
  );
  String get english => 'English';
  String get hindi => 'हिंदी';
  String get currentLanguageShort => _t('EN', 'हिं');

  // Navigation
  String get navHome => _t('Home', 'होम');
  String get navHistory => _t('History', 'इतिहास');

  // Common
  String get retry => _t('Retry', 'पुनः प्रयास करें');
  String get cancel => _t('Cancel', 'रद्द करें');
  String get delete => _t('Delete', 'हटाएं');
  String get deleteAll => _t('Delete All', 'सभी हटाएं');
  String get save => _t('Save', 'सहेजें');
  String get saved => _t('Saved', 'सहेजा गया');
  String get seeAll => _t('See all', 'सभी देखें');
  String get generating => _t('Generating...', 'तैयार हो रहा है...');
  String get done => _t('DONE', 'पूर्ण');
  String get active => _t('ACTIVE', 'सक्रिय');
  String get queued => _t('QUEUED', 'कतार में');

  // Splash Screen
  String get splashTagline => _t(
    'Next-generation architectural surface diagnostics',
    'आधुनिक दीवार सतह निरीक्षण प्रणाली',
  );
  String get neuralSurfaceEngine => _t(
    'Neural Surface Engine',
    'न्यूरल सरफेस इंजन',
  );
  String get calibrated => _t('CALIBRATED', 'कैलिब्रेटेड');
  String get calibrating => _t('CALIBRATING', 'कैलिब्रेट हो रहा है');
  String get initializeStudio => _t('Initialize Studio', 'स्टूडियो शुरू करें');

  // Onboarding
  String get skip => _t('Skip', 'छोड़ें');
  String get continueText => _t('Continue', 'जारी रखें');
  String get getStarted => _t('Get Started', 'शुरू करें');

  String get onboarding1Title => _t(
    'Surface Defect Detection',
    'सतह दोष पहचान',
  );
  String get onboarding1Subtitle => _t(
    'Cracks · Spalling · Corrosion · Dampness · Mold',
    'दरारें · पपड़ी · जंग · नमी · फफूंद',
  );
  String get onboarding1Badge => _t('READY', 'तैयार');
  String get onboarding1Headline => _t(
    'Inspect every wall with clinical precision.',
    'हर दीवार का सटीक निरीक्षण करें।',
  );
  String get onboarding1Desc => _t(
    'Capture a wall photo to detect visible cracks, coating spalling / peeling, corrosion, dampness, and mold in seconds.',
    'कुछ सेकंड में दिखाई देने वाली दरारें, कोटिंग पपड़ी / उखड़ना, जंग, नमी और फफूंद पहचानने के लिए दीवार की फोटो लें।',
  );

  String get onboarding2Title => _t(
    'Visible Surface Scope',
    'केवल दिखाई देने वाली सतह',
  );
  String get onboarding2Subtitle => _t(
    'Surface-Only Inspection',
    'केवल सतह का निरीक्षण',
  );
  String get onboarding2Badge => _t('SAFE', 'सुरक्षित');
  String get onboarding2Headline => _t(
    'Transparent AI surface diagnostics.',
    'पारदर्शी AI सतह विश्लेषण।',
  );
  String get onboarding2Desc => _t(
    'WallScan AI evaluates visible surface conditions only and never claims to detect hidden pipes, wiring, or structural safety.',
    'WallScan AI केवल दिखाई देने वाली सतह की स्थिति जांचता है और छिपे पाइप, वायरिंग या संरचनात्मक सुरक्षा का दावा नहीं करता।',
  );

  String get onboarding3Title => _t(
    'Offline-First Archive',
    'ऑफलाइन-फर्स्ट संग्रह',
  );
  String get onboarding3Subtitle => _t(
    '100% On-Device',
    '100% आपके डिवाइस पर सुरक्षित',
  );
  String get onboarding3Badge => _t('PRIVATE', 'निजी');
  String get onboarding3Headline => _t(
    'Your inspections stay on your device.',
    'आपके सभी निरीक्षण आपके डिवाइस पर रहते हैं।',
  );
  String get onboarding3Desc => _t(
    'No login or cloud account required. Review past wall scans anytime right from your inspection history.',
    'लॉगिन या क्लाउड अकाउंट की आवश्यकता नहीं है। अपने इतिहास से कभी भी पुराने स्कैन देखें।',
  );

  // Home Dashboard
  String get offlineArchiveBadge => _t(
    'OFFLINE-FIRST · ON-DEVICE ARCHIVE',
    'ऑफलाइन-फर्स्ट · डिवाइस संग्रह',
  );
  String get welcomeInspector => _t(
    'Welcome, Inspector',
    'स्वागत है, इंस्पेक्टर',
  );
  String get scannerReady => _t('SCANNER READY', 'स्कैनर तैयार');
  String get heroHeadline => _t(
    'Scan any wall surface in seconds',
    'कुछ सेकंड में किसी भी दीवार को स्कैन करें',
  );
  String get heroSubtitle => _t(
    'AI wall analysis for visible cracks, coating spalling / peeling, corrosion, dampness, and mold.',
    'दिखाई देने वाली दरारों, पपड़ी / उखड़ने, जंग, नमी और फफूंद के लिए AI दीवार विश्लेषण।',
  );
  String get scanWallNow => _t('Scan Wall Now', 'अभी दीवार स्कैन करें');

  // Shortcuts & Stats
  String get cracks => _t('Cracks', 'दरारें');
  String get spalling => _t('Spalling', 'पपड़ी');
  String get corrosion => _t('Corrosion', 'जंग');
  String get dampness => _t('Dampness', 'नमी');
  String get mold => _t('Mold', 'फफूंद');
  String get gallery => _t('Gallery', 'गैलरी');
  String get savedScans => _t('Saved Scans', 'सहेजे गए स्कैन');
  String get localDb => _t('On-Device', 'डिवाइस पर');
  String get alerts => _t('Alerts', 'अलर्ट');
  String get visible => _t('Visible', 'दृश्य');
  String get recentInspections => _t('Recent Inspections', 'हालिया निरीक्षण');
  String get noInspectionsYet => _t(
    'No inspections saved yet',
    'अभी कोई निरीक्षण सहेजा नहीं गया है',
  );
  String get noInspectionsBody => _t(
    'Tap "Scan Wall Now" or choose a wall from Gallery to run an inspection and save it here.',
    'निरीक्षण शुरू करने के लिए "अभी दीवार स्कैन करें" दबाएं या गैलरी से फोटो चुनें।',
  );

  // Scan History
  String get scanHistoryTitle => _t('Scan History', 'स्कैन इतिहास');
  String savedLocalInspections(int count) => _t(
    '$count Saved Inspections',
    '$count सहेजे गए निरीक्षण',
  );
  String get searchHistoryHint => _t(
    'Search room, wall, or defect…',
    'कमरा, दीवार या दोष खोजें…',
  );
  String filterAll(int count) => _t('All ($count)', 'सभी ($count)');
  String filterAction(int count) => _t('Action ($count)', 'कार्रवाई ($count)');
  String filterNoDetection(int count) => _t(
    'No Detection ($count)',
    'कोई दोष नहीं ($count)',
  );
  String get noSavedInspectionsTitle => _t(
    'No saved inspections yet',
    'अभी कोई सहेजा गया निरीक्षण नहीं है',
  );
  String get noMatchingScansTitle => _t(
    'No scans match your filter',
    'आपके फ़िल्टर से कोई स्कैन मेल नहीं खाता',
  );
  String get noSavedInspectionsBody => _t(
    'Capture or import a wall photo, run offline AI analysis, and tap Save Scan.',
    'दीवार की फोटो लें या चुनें, ऑफलाइन AI विश्लेषण चलाएं और स्कैन सहेजें।',
  );
  String get noMatchingScansBody => _t(
    'Try clearing your search or selecting All.',
    'खोज साफ़ करने या "सभी" चुनने का प्रयास करें।',
  );
  String get startNewScan => _t('Start New Scan', 'नया स्कैन शुरू करें');
  String get deleteInspectionTitle => _t(
    'Delete Inspection?',
    'निरीक्षण हटाएं?',
  );
  String deleteInspectionBody(String room, String wall) => _t(
    'Remove "$room · $wall" from history?',
    'इतिहास से "$room · $wall" हटाएं?',
  );
  String get deleteAllHistoryTitle => _t(
    'Delete All History?',
    'सारा इतिहास हटाएं?',
  );
  String get deleteAllHistoryBody => _t(
    'This will permanently remove all saved wall scans and inspection images from this device.',
    'इससे इस डिवाइस से सभी सहेजे गए वॉल स्कैन और निरीक्षण फोटो स्थायी रूप से हट जाएंगे।',
  );
  String scoreLabel(int score) => _t('Score $score', 'स्कोर $score');

  // Gallery Selection
  String get gallerySelectionTitle => _t('Gallery Selection', 'गैलरी चयन');
  String get gallerySelectionSubtitle => _t(
    'Select a real wall photo for offline AI analysis',
    'ऑफलाइन AI विश्लेषण के लिए दीवार की असली फोटो चुनें',
  );
  String get devicePhotoLibrary => _t(
    'Device Photo Library',
    'डिवाइस फोटो लाइब्रेरी',
  );
  String get galleryOfflineTag => _t(
    'JPG / PNG · Processed 100% offline',
    'JPG / PNG · 100% ऑफलाइन प्रोसेसिंग',
  );
  String get chooseFromGallery => _t(
    'Choose from Gallery',
    'गैलरी से चुनें',
  );
  String get aiCapabilitiesTitle => _t(
    'AI Wall Analysis Capabilities',
    'AI दीवार विश्लेषण क्षमताएं',
  );
  String get detectsVisibleConditions => _t(
    'Detects visible surface conditions:',
    'दिखाई देने वाली सतह स्थितियों की पहचान करता है:',
  );
  String get capCrack => _t('Crack', 'दरार');
  String get capSpalling => _t(
    'Coating Spalling / Peeling',
    'कोटिंग पपड़ी / उखड़ना',
  );
  String get capCorrosion => _t('Surface Corrosion', 'सतही जंग');
  String get capDampness => _t(
    'Dampness / Moisture Stains',
    'नमी / सीलन के दाग',
  );
  String get capMold => _t(
    'Visible Mold / Fungus',
    'दिखाई देने वाली फफूंद / मोल्ड',
  );
  String get capDisclaimer => _t(
    'Visual surface assessment only. Does not detect hidden damage, pipes, wiring, or structural safety.',
    'केवल दृश्य सतह मूल्यांकन। यह छिपी क्षति, पाइप, वायरिंग या संरचनात्मक सुरक्षा का पता नहीं लगाता।',
  );

  // Camera Scanner
  String get liveCameraReady => _t(
    'LIVE CAMERA · READY',
    'लाइव कैमरा · तैयार',
  );
  String get cameraUnavailable => _t(
    'CAMERA UNAVAILABLE',
    'कैमरा उपलब्ध नहीं',
  );
  String get initializingCamera => _t(
    'INITIALIZING CAMERA',
    'कैमरा शुरू हो रहा है',
  );
  String get alignWallHint => _t(
    'Align visible wall surface inside frame and capture',
    'दिखाई देने वाली दीवार की सतह को फ्रेम में रखकर फोटो लें',
  );
  String get chooseGalleryBelow => _t(
    'Choose a photo from the gallery below',
    'नीचे दी गई गैलरी से फोटो चुनें',
  );
  String get startingCamera => _t(
    'Starting live wall camera...',
    'लाइव वॉल कैमरा शुरू हो रहा है...',
  );

  // Image Preview
  String get capturePreview => _t('Capture Preview', 'कैप्चर प्रीव्यू');
  String get wallLocationLabel => _t(
    'Wall Location Label',
    'दीवार स्थान लेबल',
  );
  String get wallLocationHint => _t(
    'e.g. Living Room · North Wall',
    'जैसे: लिविंग रूम · उत्तरी दीवार',
  );
  String get saveLocation => _t('Save Location', 'स्थान सहेजें');
  String get preflightPassed => _t(
    'Pre-Flight Quality Passed',
    'प्री-फ़्लाइट गुणवत्ता पास',
  );
  String modeLabel(String mode) => _t('Mode: $mode', 'मोड: $mode');
  String get sampleReady => _t('SAMPLE · READY', 'सैंपल · तैयार');
  String get readyForAi => _t('READY FOR AI', 'AI के लिए तैयार');
  String get retake => _t('Retake', 'दोबारा लें');
  String get analyzeWall => _t('Analyze Wall', 'दीवार का विश्लेषण करें');

  // Analysis Loading
  String get analysisComplete => _t(
    'Wall Analysis Complete',
    'दीवार विश्लेषण पूर्ण',
  );
  String get analyzingSurface => _t(
    'Analyzing Wall Surface...',
    'दीवार की सतह का विश्लेषण हो रहा है...',
  );
  String get retryOnDeviceAnalysis => _t(
    'Retry Analysis',
    'विश्लेषण पुनः प्रयास करें',
  );
  String get dailyLimitReachedTitle => _t(
    'Scan Limit Reached',
    'स्कैन सीमा पूरी हो गई',
  );
  String get dailyLimitReachedBody => _t(
    'This device has used all 5 included AI scans.',
    'इस डिवाइस ने सभी 5 शामिल AI स्कैन का उपयोग कर लिया है।',
  );
  String get noInternetTitle => _t(
    'No Internet Connection',
    'इंटरनेट कनेक्शन नहीं है',
  );
  String get noInternetBody => _t(
    'Internet is required to scan wall surfaces with AI. Please connect and try again.',
    'AI से दीवार की सतह स्कैन करने के लिए इंटरनेट आवश्यक है। कृपया कनेक्ट करके फिर से प्रयास करें।',
  );
  String get ok => _t('OK', 'ठीक है');
  String get stagePreparing => _t(
    'Preparing wall image',
    'दीवार की छवि तैयार हो रही है',
  );
  String get stageAnalyzing => _t(
    'AI wall surface analysis',
    'AI दीवार सतह विश्लेषण',
  );
  String get stageMapping => _t(
    'Mapping detected issues',
    'पहचाने गए दोष मैप हो रहे हैं',
  );
  String get viewDiagnosticResults => _t(
    'View Diagnostic Results',
    'निदान परिणाम देखें',
  );

  // Scan Results & Details
  String get scanResultsTitle => _t('Scan Results', 'स्कैन परिणाम');
  String get noScanData => _t(
    'No scan data provided.',
    'कोई स्कैन डेटा उपलब्ध नहीं है।',
  );
  String get saveScan => _t('Save Scan', 'स्कैन सहेजें');
  String get exportPdfReport => _t(
    'Export PDF Report',
    'PDF रिपोर्ट निर्यात करें',
  );
  String get exportPdf => _t('Export PDF', 'PDF निर्यात');
  String get issueBreakdown => _t('Issue Breakdown', 'दोष विवरण');
  String get resolved => _t('Resolved', 'हल हो गया');
  String get markResolved => _t('Mark Resolved', 'हल के रूप में चिह्नित करें');
  String get severityHigh => _t('High', 'उच्च');
  String get severityModerate => _t('Moderate', 'मध्यम');

  // Profile & Theme
  String get profileTitle => _t('Profile', 'प्रोफ़ाइल');
  String get profileSubtitle => _t(
    'Inspector dashboard, theme & language',
    'इंस्पेक्टर डैशबोर्ड, थीम और भाषा',
  );
  String get inspectorName => _t('WallScan Inspector', 'वॉलस्कैन इंस्पेक्टर');
  String get overviewStats => _t('Overview', 'सारांश');
  String get totalScans => _t('Total Scans', 'कुल स्कैन');
  String get totalAlerts => _t('Active Alerts', 'सक्रिय अलर्ट');
  String get totalIssues => _t('Total Issues', 'कुल दोष');
  String get themeLabel => _t('Appearance', 'थीम');
  String get themeSubtitle => _t(
    'Switch between White and Black theme',
    'सफ़ेद (लाइट) और काली (डार्क) थीम चुनें',
  );
  String get lightThemeLabel => _t('White', 'सफ़ेद');
  String get darkThemeLabel => _t('Black', 'काला');

  // About & Privacy
  String get aboutPrivacyTitle => _t('About & Privacy', 'परिचय और गोपनीयता');
  String get aboutBrandSubtitle => _t(
    'AI wall surface inspection powered by Gemini Flash with local on-device history storage.',
    'स्थानीय डिवाइस इतिहास संग्रह और Gemini Flash AI के साथ दृश्य दीवार सतह निरीक्षण।',
  );
  String get aboutScopeTitle => _t(
    'AI Wall Analysis & Scope',
    'AI दीवार विश्लेषण और सीमाएं',
  );
  String get aboutScopeBody => _t(
    'WallScan AI performs visual condition assessment for visible wall surfaces.',
    'WallScan AI दिखाई देने वाली दीवार की सतहों का दृश्य स्थिति मूल्यांकन करता है।',
  );
  String get aboutScopeBullet1 => _t(
    'Supported detection categories: Crack, Coating Spalling / Peeling, Surface Corrosion, Dampness / Moisture, and Mold / Fungus.',
    'समर्थित श्रेणियां: दरार, कोटिंग पपड़ी / उखड़ना, सतही जंग, नमी / सीलन और फफूंद।',
  );
  String get aboutScopeBullet2 => _t(
    'Visual assessment only: Camera-based analysis cannot inspect inside walls, determine crack depth, or certify structural safety.',
    'केवल दृश्य मूल्यांकन: कैमरा आधारित विश्लेषण दीवार के अंदर नहीं देख सकता, दरार की गहराई नहीं माप सकता और न ही संरचनात्मक सुरक्षा प्रमाणित कर सकता है।',
  );
  String get aboutPrivacyCardTitle => _t(
    'Privacy & Storage',
    'गोपनीयता और स्टोरेज',
  );
  String get aboutPrivacyCardBody => _t(
    'Wall analysis requires an internet connection. Your scan history, images, and PDF reports are saved locally on your device.',
    'दीवार विश्लेषण के लिए इंटरनेट कनेक्शन आवश्यक है। आपका स्कैन इतिहास, फोटो और PDF रिपोर्ट केवल आपके डिवाइस पर सहेजे जाते हैं।',
  );
  String get aboutPrivacyBullet1 => _t(
    'Internet connection is required to run AI wall surface analysis via Gemini API.',
    'Gemini API से AI दीवार सतह विश्लेषण के लिए इंटरनेट कनेक्शन आवश्यक है।',
  );
  String get aboutPrivacyBullet2 => _t(
    'No login, no Firebase account, and no cloud history database required.',
    'कोई लॉगिन, कोई Firebase अकाउंट और कोई क्लाउड इतिहास डेटाबेस आवश्यक नहीं है।',
  );
  String get aboutPrivacyBullet3 => _t(
    'Scan records, images, and PDF reports are stored strictly in private on-device storage.',
    'स्कैन रिकॉर्ड, फोटो और PDF रिपोर्ट केवल आपके डिवाइस के निजी स्टोरेज में सहेजे जाते हैं।',
  );

  // Safety & Disclosures
  String get safetyDisclaimer => _t(
    'WallScan AI inspects visible wall surfaces only. It does not detect hidden structural damage, internal pipes, or electrical wiring, and does not certify structural safety.',
    'WallScan AI केवल दिखाई देने वाली दीवार की सतहों का निरीक्षण करता है। यह छिपी हुई संरचनात्मक क्षति, आंतरिक पाइप या बिजली की वायरिंग का पता नहीं लगाता और न ही संरचनात्मक सुरक्षा को प्रमाणित करता है।',
  );
  String get sampleBannerLabel => _t(
    'SAMPLE DEMO ANALYSIS · VISIBLE SURFACE ONLY',
    'सैंपल डेमो विश्लेषण · केवल दिखाई देने वाली सतह',
  );

  // Scan Results Detailed
  String detectedAreasCount(int count) => _t(
    '$count DETECTED AREAS',
    '$count पहचाने गए क्षेत्र',
  );
  String get visualConditionAssessment => _t(
    'VISUAL CONDITION ASSESSMENT',
    'दृश्य स्थिति मूल्यांकन',
  );
  String get noDefectsDetected => _t(
    'No Defects Detected',
    'कोई दोष नहीं मिला',
  );
  String get attentionRecommended => _t(
    'Attention Recommended',
    'ध्यान देने की सलाह',
  );
  String get monitorSurface => _t(
    'Monitor Surface',
    'सतह पर नज़र रखें',
  );
  String get aiAnalysisZeroIssues => _t(
    'AI Wall Analysis · 0 issues detected',
    'AI दीवार विश्लेषण · 0 दोष मिले',
  );
  String analysisConfidenceCount(num confidence, int count) => _t(
    'Analysis Confidence: $confidence% · $count areas',
    'विश्लेषण विश्वास: $confidence% · $count क्षेत्र',
  );
  String get metricHigh => _t('HIGH', 'उच्च');
  String get metricModerate => _t('MODERATE', 'मध्यम');
  String get metricAreas => _t('AREAS', 'क्षेत्र');
  String get detectedIssues => _t('Detected Issues', 'पहचाने गए दोष');
  String foundCount(int count) => _t('$count FOUND', '$count मिले');
  String get noVisibleDefectsTitle => _t(
    'No Visible Defects Detected',
    'कोई दृश्य दोष नहीं मिला',
  );
  String get noVisibleDefectsBody => _t(
    'AI Wall Analysis did not detect cracks, coating spalling / peeling, corrosion, dampness, or mold above the confidence threshold. No detection does not certify that the wall is safe or free from hidden damage or structural issues.',
    'AI दीवार विश्लेषण ने विश्वास सीमा से ऊपर कोई दरार, कोटिंग पपड़ी / उखड़ना, जंग, नमी या फफूंद नहीं पाया। कोई दोष न मिलना यह प्रमाणित नहीं करता कि दीवार सुरक्षित है या छिपी क्षति से मुक्त है।',
  );
  String get severityLow => _t('Low', 'कम');
  String analysisConfidencePct(num confidence) => _t(
    'ANALYSIS CONFIDENCE $confidence%',
    'विश्लेषण विश्वास $confidence%',
  );
  String get inspect => _t('Inspect', 'जांचें');

  // Scan Details Detailed
  String get analysisConfidenceLabel => _t(
    'Analysis Confidence',
    'विश्लेषण विश्वास',
  );
  String get substrateLayer => _t('Substrate Layer', 'सतह परत');
  String get orientation => _t('Orientation', 'दिशा');
  String get actionWindow => _t('Action Window', 'कार्रवाई समय');
  String get probableCause => _t('Probable Cause', 'संभावित कारण');
  String get maintenanceRecommendations => _t(
    'Maintenance Recommendations',
    'रखरखाव सुझाव',
  );

  // Camera Scanner Controls & States
  String get closeScanner => _t('Close scanner', 'स्कैनर बंद करें');
  String get toggleFlash => _t('Toggle flash', 'फ्लैश चालू/बंद');
  String get switchCamera => _t('Switch camera', 'कैमरा बदलें');
  String get openGallery => _t('Open gallery', 'गैलरी खोलें');
  String get toggleGrid => _t('Toggle grid overlay', 'ग्रिड चालू/बंद');
  String get preparingCamera => _t('Preparing Camera', 'कैमरा तैयार हो रहा है');
  String get cameraAccessDenied => _t(
    'Camera Access Denied',
    'कैमरा अनुमति अस्वीकृत',
  );
  String get cameraInitFailed => _t(
    'Camera Initialization Failed',
    'कैमरा शुरू नहीं हो सका',
  );
  String get retryCamera => _t('Retry Camera', 'कैमरा पुनः प्रयास करें');

  // Analysis Pass Labels
  String get passComplete => _t('ANALYSIS · COMPLETE', 'विश्लेषण · पूर्ण');
  String get passAssessment => _t(
    'PASS 3/3 · ASSESSMENT',
    'चरण 3/3 · मूल्यांकन',
  );
  String get passDetection => _t('PASS 2/3 · DETECTION', 'चरण 2/3 · पहचान');
  String get passPreparation => _t(
    'PASS 1/3 · PREPARATION',
    'चरण 1/3 · तैयारी',
  );

  // Dynamic Label Helpers
  String localizeScanMode(String mode) {
    switch (mode) {
      case 'Standard AI':
        return _t('Standard AI', 'स्टैंडर्ड AI');
      case 'Crack':
        return _t('Crack', 'दरार');
      case 'Spalling':
        return _t('Spalling', 'पपड़ी');
      case 'Corrosion':
        return _t('Corrosion', 'जंग');
      case 'Dampness':
        return _t('Dampness', 'नमी');
      case 'Mold':
        return _t('Mold', 'फफूंद');
      default:
        return mode;
    }
  }

  String localizeBadgeText(String badge) {
    final lower = badge.toLowerCase();
    if (lower.contains('attention') || lower.contains('action')) {
      return _t('Attention', 'ध्यान दें');
    }
    if (lower.contains('monitor')) {
      return _t('Monitor', 'नज़र रखें');
    }
    if (lower.contains('clear') || lower.contains('no defect')) {
      return _t('Clear', 'साफ़');
    }
    return badge;
  }

  String localizeAnalysisStage(String raw) {
    if (!isHindi) return raw;
    final lower = raw.toLowerCase();
    if (lower.contains('complete')) return 'दीवार विश्लेषण पूर्ण';
    if (lower.contains('prepar')) return 'दीवार की छवि तैयार हो रही है…';
    if (lower.contains('preprocess') || lower.contains('resiz')) {
      return 'छवि का आकार और गुणवत्ता जांची जा रही है…';
    }
    if (lower.contains('infer') || lower.contains('run') || lower.contains('analyz')) {
      return 'AI दीवार सतह का विश्लेषण कर रहा है…';
    }
    if (lower.contains('map') || lower.contains('post') || lower.contains('build')) {
      return 'पहचाने गए दोष मैप हो रहे हैं…';
    }
    return raw;
  }
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      locale.languageCode == 'en' || locale.languageCode == 'hi';

  @override
  Future<AppLocalizations> load(Locale locale) async =>
      AppLocalizations(locale);

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppLocalizations> old) =>
      false;
}

extension BuildContextL10n on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
