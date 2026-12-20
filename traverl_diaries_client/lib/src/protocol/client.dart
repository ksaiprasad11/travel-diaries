/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'dart:typed_data' as _idt;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:traverl_diaries_client/src/protocol/ai_assistant_response.dart'
    as _ike9s38t;
import 'package:traverl_diaries_client/src/protocol/greetings/greeting.dart'
    as _imj75w4c;
import 'package:traverl_diaries_client/src/protocol/language_code.dart'
    as _irftecjm;
import 'package:traverl_diaries_client/src/protocol/moderation_queue_item.dart'
    as _iaadbd53;
import 'package:traverl_diaries_client/src/protocol/moderation_review_details.dart'
    as _i9awawqw;
import 'package:traverl_diaries_client/src/protocol/moderation_stats.dart'
    as _ixs0z95z;
import 'package:traverl_diaries_client/src/protocol/place.dart' as _il33bd9p;
import 'package:traverl_diaries_client/src/protocol/story.dart' as _iypowva5;
import 'package:traverl_diaries_client/src/protocol/story_details.dart'
    as _isitujbo;
import 'package:traverl_diaries_client/src/protocol/story_status.dart'
    as _i0vz0rhd;
import 'package:traverl_diaries_client/src/protocol/translation_result.dart'
    as _ir8lv66j;
import 'package:traverl_diaries_client/src/protocol/user_profile.dart'
    as _i58bo0gw;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// {@category Endpoint}
class EndpointAiAssistant extends _isc.EndpointRef {
  EndpointAiAssistant(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'aiAssistant';

  _ida.Future<_ike9s38t.AiAssistantResponse> summarizeStory({
    required int storyId,
    required _irftecjm.LanguageCode language,
  }) => caller.callServerEndpoint<_ike9s38t.AiAssistantResponse>(
    'aiAssistant',
    'summarizeStory',
    {
      'storyId': storyId,
      'language': language,
    },
  );

  _ida.Future<_ike9s38t.AiAssistantResponse> askAboutStory({
    required int storyId,
    required String question,
    required _irftecjm.LanguageCode language,
  }) => caller.callServerEndpoint<_ike9s38t.AiAssistantResponse>(
    'aiAssistant',
    'askAboutStory',
    {
      'storyId': storyId,
      'question': question,
      'language': language,
    },
  );

  _ida.Future<String> identifyPlaceFromImage({
    required _idt.ByteData imageBytes,
    required String mimeType,
  }) => caller.callServerEndpoint<String>(
    'aiAssistant',
    'identifyPlaceFromImage',
    {
      'imageBytes': imageBytes,
      'mimeType': mimeType,
    },
  );
}

/// {@category Endpoint}
class EndpointModeration extends _isc.EndpointRef {
  EndpointModeration(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'moderation';

  _ida.Future<_ixs0z95z.ModerationStats> getStats() =>
      caller.callServerEndpoint<_ixs0z95z.ModerationStats>(
        'moderation',
        'getStats',
        {},
      );

  _ida.Future<List<_iaadbd53.ModerationQueueItem>> listQueue({
    _i0vz0rhd.StoryStatus? status,
    String? search,
  }) => caller.callServerEndpoint<List<_iaadbd53.ModerationQueueItem>>(
    'moderation',
    'listQueue',
    {
      'status': status,
      'search': search,
    },
  );

  _ida.Future<_i9awawqw.ModerationReviewDetails?> getReviewDetails(
    int storyId,
  ) => caller.callServerEndpoint<_i9awawqw.ModerationReviewDetails?>(
    'moderation',
    'getReviewDetails',
    {'storyId': storyId},
  );

  _ida.Future<_iypowva5.Story> reviewStory({
    required int storyId,
    required _i0vz0rhd.StoryStatus newStatus,
    String? notes,
  }) => caller.callServerEndpoint<_iypowva5.Story>(
    'moderation',
    'reviewStory',
    {
      'storyId': storyId,
      'newStatus': newStatus,
      'notes': notes,
    },
  );

  /// Idempotent demo data seeder for Hyderabad landmarks (moderator-only).
  _ida.Future<int> seedDemoData() => caller.callServerEndpoint<int>(
    'moderation',
    'seedDemoData',
    {},
  );
}

/// {@category Endpoint}
class EndpointPlace extends _isc.EndpointRef {
  EndpointPlace(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'place';

  _ida.Future<List<_il33bd9p.Place>> listPlaces({
    String? category,
    required int limit,
  }) => caller.callServerEndpoint<List<_il33bd9p.Place>>(
    'place',
    'listPlaces',
    {
      'category': category,
      'limit': limit,
    },
  );

  _ida.Future<_il33bd9p.Place?> getPlaceById(int id) =>
      caller.callServerEndpoint<_il33bd9p.Place?>(
        'place',
        'getPlaceById',
        {'id': id},
      );

  _ida.Future<List<_il33bd9p.Place>> getNearbyPlaces({
    required double latitude,
    required double longitude,
    required double radiusMeters,
  }) => caller.callServerEndpoint<List<_il33bd9p.Place>>(
    'place',
    'getNearbyPlaces',
    {
      'latitude': latitude,
      'longitude': longitude,
      'radiusMeters': radiusMeters,
    },
  );
}

/// {@category Endpoint}
class EndpointStory extends _isc.EndpointRef {
  EndpointStory(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'story';

  _ida.Future<List<_iypowva5.Story>> listApprovedStories({
    required int limit,
  }) => caller.callServerEndpoint<List<_iypowva5.Story>>(
    'story',
    'listApprovedStories',
    {'limit': limit},
  );

  _ida.Future<List<_iypowva5.Story>> listStoriesByPlace(int placeId) =>
      caller.callServerEndpoint<List<_iypowva5.Story>>(
        'story',
        'listStoriesByPlace',
        {'placeId': placeId},
      );

  _ida.Future<_iypowva5.Story?> getStoryById(int id) =>
      caller.callServerEndpoint<_iypowva5.Story?>(
        'story',
        'getStoryById',
        {'id': id},
      );

  _ida.Future<_isitujbo.StoryDetails?> getStoryDetails(int storyId) =>
      caller.callServerEndpoint<_isitujbo.StoryDetails?>(
        'story',
        'getStoryDetails',
        {'storyId': storyId},
      );

  _ida.Future<String> uploadMedia(
    String path,
    _idt.ByteData data,
  ) => caller.callServerEndpoint<String>(
    'story',
    'uploadMedia',
    {
      'path': path,
      'data': data,
    },
  );

  _ida.Future<_idt.ByteData?> getMediaBytes({
    required int storyId,
    required String storagePath,
  }) => caller.callServerEndpoint<_idt.ByteData?>(
    'story',
    'getMediaBytes',
    {
      'storyId': storyId,
      'storagePath': storagePath,
    },
  );

  _ida.Future<_iypowva5.Story> createStorySubmission({
    required String title,
    required String content,
    required String category,
    required _irftecjm.LanguageCode originalLanguage,
    int? placeId,
    String? placeName,
    String? placeCity,
    String? placeState,
    double? latitude,
    double? longitude,
    required List<String> imagePaths,
    String? audioPath,
    int? audioDurationSeconds,
    String? sourceTitle,
    String? sourceUrl,
    String? sourceCitation,
  }) => caller.callServerEndpoint<_iypowva5.Story>(
    'story',
    'createStorySubmission',
    {
      'title': title,
      'content': content,
      'category': category,
      'originalLanguage': originalLanguage,
      'placeId': placeId,
      'placeName': placeName,
      'placeCity': placeCity,
      'placeState': placeState,
      'latitude': latitude,
      'longitude': longitude,
      'imagePaths': imagePaths,
      'audioPath': audioPath,
      'audioDurationSeconds': audioDurationSeconds,
      'sourceTitle': sourceTitle,
      'sourceUrl': sourceUrl,
      'sourceCitation': sourceCitation,
    },
  );

  _ida.Future<List<_iypowva5.Story>> listMySubmissions() =>
      caller.callServerEndpoint<List<_iypowva5.Story>>(
        'story',
        'listMySubmissions',
        {},
      );

  _ida.Future<bool> toggleBookmark(int storyId) =>
      caller.callServerEndpoint<bool>(
        'story',
        'toggleBookmark',
        {'storyId': storyId},
      );

  _ida.Future<List<_isitujbo.StoryDetails>> listBookmarkedStories() =>
      caller.callServerEndpoint<List<_isitujbo.StoryDetails>>(
        'story',
        'listBookmarkedStories',
        {},
      );

  _ida.Future<_ir8lv66j.TranslationResult> getStoryTranslation({
    required int storyId,
    required _irftecjm.LanguageCode targetLanguage,
  }) => caller.callServerEndpoint<_ir8lv66j.TranslationResult>(
    'story',
    'getStoryTranslation',
    {
      'storyId': storyId,
      'targetLanguage': targetLanguage,
    },
  );
}

/// {@category Endpoint}
class EndpointUserProfile extends _isc.EndpointRef {
  EndpointUserProfile(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'userProfile';

  _ida.Future<_i58bo0gw.UserProfile?> getCurrentProfile() =>
      caller.callServerEndpoint<_i58bo0gw.UserProfile?>(
        'userProfile',
        'getCurrentProfile',
        {},
      );

  _ida.Future<_i58bo0gw.UserProfile> upsertProfile({
    required String displayName,
    required _irftecjm.LanguageCode preferredLanguage,
    String? bio,
  }) => caller.callServerEndpoint<_i58bo0gw.UserProfile>(
    'userProfile',
    'upsertProfile',
    {
      'displayName': displayName,
      'preferredLanguage': preferredLanguage,
      'bio': bio,
    },
  );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_imj75w4c.Greeting> hello(String name) =>
      caller.callServerEndpoint<_imj75w4c.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointAiAssistant aiAssistant = EndpointAiAssistant(this);

  late final EndpointModeration moderation = EndpointModeration(this);

  late final EndpointPlace place = EndpointPlace(this);

  late final EndpointStory story = EndpointStory(this);

  late final EndpointUserProfile userProfile = EndpointUserProfile(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'aiAssistant': aiAssistant,
    'moderation': moderation,
    'place': place,
    'story': story,
    'userProfile': userProfile,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
