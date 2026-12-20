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
import 'dart:typed_data' as _idt;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'package:traverl_diaries_server/src/generated/language_code.dart'
    as _injliscx;
import 'package:traverl_diaries_server/src/generated/story_status.dart'
    as _iy1qt4ah;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../endpoints/ai_assistant_endpoint.dart' as _iix7si4u;
import '../endpoints/moderation_endpoint.dart' as _inrg2i73;
import '../endpoints/place_endpoint.dart' as _ilyqdzjc;
import '../endpoints/story_endpoint.dart' as _iiu4mi32;
import '../endpoints/user_profile_endpoint.dart' as _i5r4pchv;
import '../greetings/greeting_endpoint.dart' as _il624ik7;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'aiAssistant': _iix7si4u.AiAssistantEndpoint()
        ..initialize(
          server,
          'aiAssistant',
          null,
        ),
      'moderation': _inrg2i73.ModerationEndpoint()
        ..initialize(
          server,
          'moderation',
          null,
        ),
      'place': _ilyqdzjc.PlaceEndpoint()
        ..initialize(
          server,
          'place',
          null,
        ),
      'story': _iiu4mi32.StoryEndpoint()
        ..initialize(
          server,
          'story',
          null,
        ),
      'userProfile': _i5r4pchv.UserProfileEndpoint()
        ..initialize(
          server,
          'userProfile',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['aiAssistant'] = _is.EndpointConnector(
      name: 'aiAssistant',
      endpoint: endpoints['aiAssistant']!,
      methodConnectors: {
        'summarizeStory': _is.MethodConnector(
          name: 'summarizeStory',
          params: {
            'storyId': _is.ParameterDescription(
              name: 'storyId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'language': _is.ParameterDescription(
              name: 'language',
              type: _is.getType<_injliscx.LanguageCode>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['aiAssistant'] as _iix7si4u.AiAssistantEndpoint)
                      .summarizeStory(
                        session,
                        storyId: params['storyId'],
                        language: params['language'],
                      ),
        ),
        'askAboutStory': _is.MethodConnector(
          name: 'askAboutStory',
          params: {
            'storyId': _is.ParameterDescription(
              name: 'storyId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'question': _is.ParameterDescription(
              name: 'question',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'language': _is.ParameterDescription(
              name: 'language',
              type: _is.getType<_injliscx.LanguageCode>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['aiAssistant'] as _iix7si4u.AiAssistantEndpoint)
                      .askAboutStory(
                        session,
                        storyId: params['storyId'],
                        question: params['question'],
                        language: params['language'],
                      ),
        ),
        'identifyPlaceFromImage': _is.MethodConnector(
          name: 'identifyPlaceFromImage',
          params: {
            'imageBytes': _is.ParameterDescription(
              name: 'imageBytes',
              type: _is.getType<_idt.ByteData>(),
              nullable: false,
            ),
            'mimeType': _is.ParameterDescription(
              name: 'mimeType',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['aiAssistant'] as _iix7si4u.AiAssistantEndpoint)
                      .identifyPlaceFromImage(
                        session,
                        imageBytes: params['imageBytes'],
                        mimeType: params['mimeType'],
                      ),
        ),
      },
    );
    connectors['moderation'] = _is.EndpointConnector(
      name: 'moderation',
      endpoint: endpoints['moderation']!,
      methodConnectors: {
        'getStats': _is.MethodConnector(
          name: 'getStats',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['moderation'] as _inrg2i73.ModerationEndpoint)
                      .getStats(session),
        ),
        'listQueue': _is.MethodConnector(
          name: 'listQueue',
          params: {
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_iy1qt4ah.StoryStatus?>(),
              nullable: true,
            ),
            'search': _is.ParameterDescription(
              name: 'search',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['moderation'] as _inrg2i73.ModerationEndpoint)
                      .listQueue(
                        session,
                        status: params['status'],
                        search: params['search'],
                      ),
        ),
        'getReviewDetails': _is.MethodConnector(
          name: 'getReviewDetails',
          params: {
            'storyId': _is.ParameterDescription(
              name: 'storyId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['moderation'] as _inrg2i73.ModerationEndpoint)
                      .getReviewDetails(
                        session,
                        params['storyId'],
                      ),
        ),
        'reviewStory': _is.MethodConnector(
          name: 'reviewStory',
          params: {
            'storyId': _is.ParameterDescription(
              name: 'storyId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'newStatus': _is.ParameterDescription(
              name: 'newStatus',
              type: _is.getType<_iy1qt4ah.StoryStatus>(),
              nullable: false,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['moderation'] as _inrg2i73.ModerationEndpoint)
                      .reviewStory(
                        session,
                        storyId: params['storyId'],
                        newStatus: params['newStatus'],
                        notes: params['notes'],
                      ),
        ),
        'seedDemoData': _is.MethodConnector(
          name: 'seedDemoData',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['moderation'] as _inrg2i73.ModerationEndpoint)
                      .seedDemoData(session),
        ),
      },
    );
    connectors['place'] = _is.EndpointConnector(
      name: 'place',
      endpoint: endpoints['place']!,
      methodConnectors: {
        'listPlaces': _is.MethodConnector(
          name: 'listPlaces',
          params: {
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['place'] as _ilyqdzjc.PlaceEndpoint).listPlaces(
                    session,
                    category: params['category'],
                    limit: params['limit'],
                  ),
        ),
        'getPlaceById': _is.MethodConnector(
          name: 'getPlaceById',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['place'] as _ilyqdzjc.PlaceEndpoint).getPlaceById(
                    session,
                    params['id'],
                  ),
        ),
        'getNearbyPlaces': _is.MethodConnector(
          name: 'getNearbyPlaces',
          params: {
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'radiusMeters': _is.ParameterDescription(
              name: 'radiusMeters',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['place'] as _ilyqdzjc.PlaceEndpoint)
                  .getNearbyPlaces(
                    session,
                    latitude: params['latitude'],
                    longitude: params['longitude'],
                    radiusMeters: params['radiusMeters'],
                  ),
        ),
      },
    );
    connectors['story'] = _is.EndpointConnector(
      name: 'story',
      endpoint: endpoints['story']!,
      methodConnectors: {
        'listApprovedStories': _is.MethodConnector(
          name: 'listApprovedStories',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['story'] as _iiu4mi32.StoryEndpoint)
                  .listApprovedStories(
                    session,
                    limit: params['limit'],
                  ),
        ),
        'listStoriesByPlace': _is.MethodConnector(
          name: 'listStoriesByPlace',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['story'] as _iiu4mi32.StoryEndpoint)
                  .listStoriesByPlace(
                    session,
                    params['placeId'],
                  ),
        ),
        'getStoryById': _is.MethodConnector(
          name: 'getStoryById',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['story'] as _iiu4mi32.StoryEndpoint).getStoryById(
                    session,
                    params['id'],
                  ),
        ),
        'getStoryDetails': _is.MethodConnector(
          name: 'getStoryDetails',
          params: {
            'storyId': _is.ParameterDescription(
              name: 'storyId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['story'] as _iiu4mi32.StoryEndpoint)
                  .getStoryDetails(
                    session,
                    params['storyId'],
                  ),
        ),
        'uploadMedia': _is.MethodConnector(
          name: 'uploadMedia',
          params: {
            'path': _is.ParameterDescription(
              name: 'path',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'data': _is.ParameterDescription(
              name: 'data',
              type: _is.getType<_idt.ByteData>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['story'] as _iiu4mi32.StoryEndpoint).uploadMedia(
                    session,
                    params['path'],
                    params['data'],
                  ),
        ),
        'getMediaBytes': _is.MethodConnector(
          name: 'getMediaBytes',
          params: {
            'storyId': _is.ParameterDescription(
              name: 'storyId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'storagePath': _is.ParameterDescription(
              name: 'storagePath',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['story'] as _iiu4mi32.StoryEndpoint).getMediaBytes(
                    session,
                    storyId: params['storyId'],
                    storagePath: params['storagePath'],
                  ),
        ),
        'createStorySubmission': _is.MethodConnector(
          name: 'createStorySubmission',
          params: {
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'content': _is.ParameterDescription(
              name: 'content',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'originalLanguage': _is.ParameterDescription(
              name: 'originalLanguage',
              type: _is.getType<_injliscx.LanguageCode>(),
              nullable: false,
            ),
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'placeName': _is.ParameterDescription(
              name: 'placeName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'placeCity': _is.ParameterDescription(
              name: 'placeCity',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'placeState': _is.ParameterDescription(
              name: 'placeState',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'imagePaths': _is.ParameterDescription(
              name: 'imagePaths',
              type: _is.getType<List<String>>(),
              nullable: false,
            ),
            'audioPath': _is.ParameterDescription(
              name: 'audioPath',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'audioDurationSeconds': _is.ParameterDescription(
              name: 'audioDurationSeconds',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'sourceTitle': _is.ParameterDescription(
              name: 'sourceTitle',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'sourceUrl': _is.ParameterDescription(
              name: 'sourceUrl',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'sourceCitation': _is.ParameterDescription(
              name: 'sourceCitation',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['story'] as _iiu4mi32.StoryEndpoint)
                  .createStorySubmission(
                    session,
                    title: params['title'],
                    content: params['content'],
                    category: params['category'],
                    originalLanguage: params['originalLanguage'],
                    placeId: params['placeId'],
                    placeName: params['placeName'],
                    placeCity: params['placeCity'],
                    placeState: params['placeState'],
                    latitude: params['latitude'],
                    longitude: params['longitude'],
                    imagePaths: params['imagePaths'],
                    audioPath: params['audioPath'],
                    audioDurationSeconds: params['audioDurationSeconds'],
                    sourceTitle: params['sourceTitle'],
                    sourceUrl: params['sourceUrl'],
                    sourceCitation: params['sourceCitation'],
                  ),
        ),
        'listMySubmissions': _is.MethodConnector(
          name: 'listMySubmissions',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['story'] as _iiu4mi32.StoryEndpoint)
                  .listMySubmissions(session),
        ),
        'toggleBookmark': _is.MethodConnector(
          name: 'toggleBookmark',
          params: {
            'storyId': _is.ParameterDescription(
              name: 'storyId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['story'] as _iiu4mi32.StoryEndpoint)
                  .toggleBookmark(
                    session,
                    params['storyId'],
                  ),
        ),
        'listBookmarkedStories': _is.MethodConnector(
          name: 'listBookmarkedStories',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['story'] as _iiu4mi32.StoryEndpoint)
                  .listBookmarkedStories(session),
        ),
        'getStoryTranslation': _is.MethodConnector(
          name: 'getStoryTranslation',
          params: {
            'storyId': _is.ParameterDescription(
              name: 'storyId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'targetLanguage': _is.ParameterDescription(
              name: 'targetLanguage',
              type: _is.getType<_injliscx.LanguageCode>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['story'] as _iiu4mi32.StoryEndpoint)
                  .getStoryTranslation(
                    session,
                    storyId: params['storyId'],
                    targetLanguage: params['targetLanguage'],
                  ),
        ),
      },
    );
    connectors['userProfile'] = _is.EndpointConnector(
      name: 'userProfile',
      endpoint: endpoints['userProfile']!,
      methodConnectors: {
        'getCurrentProfile': _is.MethodConnector(
          name: 'getCurrentProfile',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userProfile'] as _i5r4pchv.UserProfileEndpoint)
                      .getCurrentProfile(session),
        ),
        'upsertProfile': _is.MethodConnector(
          name: 'upsertProfile',
          params: {
            'displayName': _is.ParameterDescription(
              name: 'displayName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'preferredLanguage': _is.ParameterDescription(
              name: 'preferredLanguage',
              type: _is.getType<_injliscx.LanguageCode>(),
              nullable: false,
            ),
            'bio': _is.ParameterDescription(
              name: 'bio',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userProfile'] as _i5r4pchv.UserProfileEndpoint)
                      .upsertProfile(
                        session,
                        displayName: params['displayName'],
                        preferredLanguage: params['preferredLanguage'],
                        bio: params['bio'],
                      ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
  }
}
