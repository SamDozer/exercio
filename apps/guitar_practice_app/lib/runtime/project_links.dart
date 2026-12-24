import 'package:url_launcher/url_launcher.dart';

import 'app_system.dart';

const String kRepository = 'https://github.com/SamDozer/exercio';

Future<bool> openInBrowser(Uri link) =>
    launchUrl(link, mode: LaunchMode.externalApplication);

/// The bug report form, with what the app already knows filled in.
///
/// The keys are the field ids in .github/ISSUE_TEMPLATE/bug_report.yml.
Uri bugReportLink(AppInfo info, {String? extra}) =>
    Uri.parse('$kRepository/issues/new').replace(
      queryParameters: {
        'template': 'bug_report.yml',
        if (info.version.isNotEmpty) 'version': info.version,
        if (info.android.isNotEmpty) 'android': 'Android ${info.android}',
        if (extra != null) 'extra': extra,
      },
    );
