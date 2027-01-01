import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../auth/repositories/user_repository.dart';
import '../l10n/app_localizations.dart';
import 'silo_failure_message.dart';

/// Signs the device showing [code] in as the signed-in user, and says how that
/// went.
Future<({bool approved, String message})> approveQuickConnect(
  MediaServerClient client,
  String code,
  AppLocalizations l10n,
) async {
  final silo = client.serverType == ServerType.silo;
  try {
    final approved = await client.authApi.authorizeQuickConnect(
      code,
      userId: GetIt.instance<UserRepository>().currentUser?.id,
    );
    return (
      approved: approved,
      message: switch ((approved, silo)) {
        (true, false) => l10n.quickConnectAuthorized,
        (false, false) => l10n.quickConnectInvalidOrExpired,
        (true, true) => l10n.siloApproveSignInDone,
        (false, true) => l10n.siloApproveSignInNoRequest,
      },
    );
  } on UnsupportedError {
    return (approved: false, message: l10n.quickConnectNotSupported);
  } on DioException catch (e) {
    return (approved: false, message: _errorMessage(e, l10n));
  } catch (_) {
    return (approved: false, message: l10n.quickConnectAuthorizeFailed);
  }
}

String _errorMessage(DioException e, AppLocalizations l10n) {
  final siloFailure = SiloFailure.of(e);
  if (siloFailure != null) return siloFailure.message(l10n);
  final status = e.response?.statusCode;
  final data = e.response?.data;
  final serverMessage = data is String
      ? data
      : (data is Map<String, dynamic>
            ? (data['message'] ?? data['Message'])?.toString()
            : null);

  if (status == 401) return l10n.quickConnectDisabled;
  if (status == 403) return serverMessage ?? l10n.quickConnectForbidden;
  if (status == 404) return l10n.quickConnectNotFound;
  if (serverMessage != null && serverMessage.isNotEmpty) {
    return l10n.quickConnectFailedWithMessage(serverMessage);
  }
  return l10n.quickConnectAuthorizeFailed;
}
