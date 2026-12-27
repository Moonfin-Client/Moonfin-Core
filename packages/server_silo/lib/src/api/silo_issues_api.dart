import 'package:dio/dio.dart';
import 'package:server_core/server_core.dart';

import '../silo_problem.dart';

/// Whether this viewer may report issues, from `GET /issues/status`.
class SiloIssueStatus {
  const SiloIssueStatus({
    required this.state,
    required this.allowed,
    required this.categories,
    required this.sharedWithTracker,
    this.trackerCategories = const [],
    this.commentsSupported = false,
  });

  factory SiloIssueStatus.fromJson(Map<String, dynamic> json) {
    final categories = json['categories'];
    final trackerCategories = json['tracker_categories'];
    return SiloIssueStatus(
      state: json['state'] as String? ?? '',
      allowed: json['allowed'] == true,
      categories: categories is List
          ? categories.where(_known.contains).cast<String>().toList()
          : const [],
      sharedWithTracker: json['shared_with_tracker'] == true,
      trackerCategories: trackerCategories is List
          ? trackerCategories.whereType<String>().toList()
          : const [],
      commentsSupported: json['comments_supported'] == true,
    );
  }

  /// Off: a server without issues, or one where an admin hasn't turned them
  /// on.
  static const off = SiloIssueStatus(
    state: 'unsupported',
    allowed: false,
    categories: [],
    sharedWithTracker: false,
  );

  /// `available`, `disabled`, `not_configured` or `unsupported`.
  final String state;
  final bool allowed;

  /// The categories Moonfin has a label for. Any others a newer server adds
  /// are left out.
  static const _known = {
    'video',
    'audio',
    'subtitles',
    'metadata',
    'version',
    'other',
  };

  /// The categories a report may name, in the server's order.
  final List<String> categories;

  /// New reports are also sent, with the reporter's name, to the issue
  /// tracker the admins use. Silo asks clients to say so where people report.
  final bool sharedWithTracker;

  /// The categories sent to the tracker when [sharedWithTracker]; empty means
  /// every category.
  final List<String> trackerCategories;

  /// Whether a new report in [category] goes to the tracker.
  bool sharesWithTracker(String category) =>
      sharedWithTracker &&
      (trackerCategories.isEmpty || trackerCategories.contains(category));

  /// Reporters can comment on their reports.
  final bool commentsSupported;

  bool get canReport =>
      allowed && state == 'available' && categories.isNotEmpty;
}

/// Why Silo refused a report.
enum SiloIssueReportFailure {
  /// Issues were turned off since the status was read.
  disabled,

  /// The viewer can't open the title (anymore).
  unavailable,

  /// The account has too many open reports.
  quota,

  /// The account reached the daily limit; try again later.
  later,

  /// Anything else.
  other,
}

class SiloIssueReportError implements Exception {
  const SiloIssueReportError(this.failure, [this.detail]);

  final SiloIssueReportFailure failure;
  final String? detail;

  @override
  String toString() =>
      'Silo refused the issue report (${failure.name})'
      '${detail == null ? '' : ': $detail'}';
}

/// Silo's media issue reports. Not a Moonfin interface: Jellyfin and Emby
/// have none, and Seerr issues go through the Seerr client.
class SiloIssuesApi {
  SiloIssuesApi(this._dio);

  final Dio _dio;

  /// The issues capability for the signed-in profile. [SiloIssueStatus.off]
  /// on a Silo without the route.
  Future<SiloIssueStatus> status() async {
    try {
      final response = await _dio.get<dynamic>('/api/v2/issues/status');
      final json = asJsonMap(response.data);
      return json == null ? SiloIssueStatus.off : SiloIssueStatus.fromJson(json);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return SiloIssueStatus.off;
      rethrow;
    }
  }

  /// Reports an issue with the movie, series, season or episode [contentId].
  /// [kind] is `movie`, `series`, `season` or `episode`. [submissionId] makes
  /// a retry return the same report. Throws [SiloIssueReportError] when Silo
  /// refuses it.
  Future<void> create({
    required String submissionId,
    required String kind,
    required String contentId,
    required String category,
    String? description,
  }) async {
    final text = description?.trim() ?? '';
    try {
      await _dio.post<dynamic>(
        '/api/v2/issues',
        data: {
          'submission_id': submissionId,
          'target': {'kind': kind, 'content_id': contentId},
          'category': category,
          if (text.isNotEmpty) 'description': text,
        },
        // The report sheet can't be closed while this waits, so don't hold
        // it for the client's usual 3 minutes.
        options: Options(receiveTimeout: const Duration(seconds: 30)),
      );
    } on DioException catch (e) {
      final problem = SiloProblem.of(e);
      final failure = switch (e.response?.statusCode) {
        404 => SiloIssueReportFailure.unavailable,
        409 when problem?.code == 'capability_disabled' =>
          SiloIssueReportFailure.disabled,
        429 =>
          SiloProblem.retryAfter(e) != null
              ? SiloIssueReportFailure.later
              : SiloIssueReportFailure.quota,
        _ => null,
      };
      if (failure == null && e.response == null) rethrow;
      throw SiloIssueReportError(
        failure ?? SiloIssueReportFailure.other,
        problem?.message,
      );
    }
  }
}
