/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:traverl_diaries_client/src/protocol/moderation_queue_item.dart'
    as _iaadbd53;
import 'package:traverl_diaries_client/src/protocol/place.dart' as _il33bd9p;
import 'package:traverl_diaries_client/src/protocol/story.dart' as _iypowva5;
import 'package:traverl_diaries_client/src/protocol/story_details.dart'
    as _isitujbo;
import 'ai_assistant_response.dart' as _i7nntx7s;
import 'bookmark.dart' as _ix7of1rp;
import 'contribution.dart' as _i8kiw42q;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'language_code.dart' as _ikdggm58;
import 'media_type.dart' as _irb89da8;
import 'moderation_log.dart' as _i0j16iwz;
import 'moderation_queue_item.dart' as _iylg05y3;
import 'moderation_review_details.dart' as _i59vp29a;
import 'moderation_stats.dart' as _i4debovv;
import 'place.dart' as _isaqapjx;
import 'story.dart' as _ixuwv6na;
import 'story_details.dart' as _iq4qh1pu;
import 'story_media.dart' as _ipprzizc;
import 'story_source.dart' as _iicv6qf0;
import 'story_status.dart' as _ixc1exsr;
import 'story_translation.dart' as _iba40f5y;
import 'translation_result.dart' as _igewob2j;
import 'user_profile.dart' as _ir2mn8w1;
export 'ai_assistant_response.dart';
export 'bookmark.dart';
export 'contribution.dart';
export 'greetings/greeting.dart';
export 'language_code.dart';
export 'media_type.dart';
export 'moderation_log.dart';
export 'moderation_queue_item.dart';
export 'moderation_review_details.dart';
export 'moderation_stats.dart';
export 'place.dart';
export 'story.dart';
export 'story_details.dart';
export 'story_media.dart';
export 'story_source.dart';
export 'story_status.dart';
export 'story_translation.dart';
export 'translation_result.dart';
export 'user_profile.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_i7nntx7s.AiAssistantResponse>,
          _isc.getType<_ix7of1rp.Bookmark>,
          _isc.getType<_i8kiw42q.Contribution>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_ikdggm58.LanguageCode>,
          _isc.getType<_irb89da8.MediaType>,
          _isc.getType<_i0j16iwz.ModerationLog>,
          _isc.getType<_iylg05y3.ModerationQueueItem>,
          _isc.getType<_i59vp29a.ModerationReviewDetails>,
          _isc.getType<_i4debovv.ModerationStats>,
          _isc.getType<_isaqapjx.Place>,
          _isc.getType<_ixuwv6na.Story>,
          _isc.getType<_iq4qh1pu.StoryDetails>,
          _isc.getType<_ipprzizc.StoryMedia>,
          _isc.getType<_iicv6qf0.StorySource>,
          _isc.getType<_ixc1exsr.StoryStatus>,
          _isc.getType<_iba40f5y.StoryTranslation>,
          _isc.getType<_igewob2j.TranslationResult>,
          _isc.getType<_ir2mn8w1.UserProfile>,
          _isc.getType<_i7nntx7s.AiAssistantResponse?>,
          _isc.getType<_ix7of1rp.Bookmark?>,
          _isc.getType<_i8kiw42q.Contribution?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_ikdggm58.LanguageCode?>,
          _isc.getType<_irb89da8.MediaType?>,
          _isc.getType<_i0j16iwz.ModerationLog?>,
          _isc.getType<_iylg05y3.ModerationQueueItem?>,
          _isc.getType<_i59vp29a.ModerationReviewDetails?>,
          _isc.getType<_i4debovv.ModerationStats?>,
          _isc.getType<_isaqapjx.Place?>,
          _isc.getType<_ixuwv6na.Story?>,
          _isc.getType<_iq4qh1pu.StoryDetails?>,
          _isc.getType<_ipprzizc.StoryMedia?>,
          _isc.getType<_iicv6qf0.StorySource?>,
          _isc.getType<_ixc1exsr.StoryStatus?>,
          _isc.getType<_iba40f5y.StoryTranslation?>,
          _isc.getType<_igewob2j.TranslationResult?>,
          _isc.getType<_ir2mn8w1.UserProfile?>,
          _isc.getType<List<_iicv6qf0.StorySource>>,
          _isc.getType<List<_i0j16iwz.ModerationLog>>,
          _isc.getType<List<_ipprzizc.StoryMedia>>,
          _isc.getType<List<_iaadbd53.ModerationQueueItem>>,
          _isc.getType<List<_il33bd9p.Place>>,
          _isc.getType<List<_iypowva5.Story>>,
          _isc.getType<List<String>>,
          _isc.getType<List<_isitujbo.StoryDetails>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'AiAssistantResponse',
          'Bookmark',
          'Contribution',
          'Greeting',
          'LanguageCode',
          'MediaType',
          'ModerationLog',
          'ModerationQueueItem',
          'ModerationReviewDetails',
          'ModerationStats',
          'Place',
          'Story',
          'StoryDetails',
          'StoryMedia',
          'StorySource',
          'StoryStatus',
          'StoryTranslation',
          'TranslationResult',
          'UserProfile',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i7nntx7s.AiAssistantResponse) {
      return _i7nntx7s.AiAssistantResponse.fromJson(data) as T;
    }
    if (t == _ix7of1rp.Bookmark) {
      return _ix7of1rp.Bookmark.fromJson(data) as T;
    }
    if (t == _i8kiw42q.Contribution) {
      return _i8kiw42q.Contribution.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _ikdggm58.LanguageCode) {
      return _ikdggm58.LanguageCode.fromJson(data) as T;
    }
    if (t == _irb89da8.MediaType) {
      return _irb89da8.MediaType.fromJson(data) as T;
    }
    if (t == _i0j16iwz.ModerationLog) {
      return _i0j16iwz.ModerationLog.fromJson(data) as T;
    }
    if (t == _iylg05y3.ModerationQueueItem) {
      return _iylg05y3.ModerationQueueItem.fromJson(data) as T;
    }
    if (t == _i59vp29a.ModerationReviewDetails) {
      return _i59vp29a.ModerationReviewDetails.fromJson(data) as T;
    }
    if (t == _i4debovv.ModerationStats) {
      return _i4debovv.ModerationStats.fromJson(data) as T;
    }
    if (t == _isaqapjx.Place) {
      return _isaqapjx.Place.fromJson(data) as T;
    }
    if (t == _ixuwv6na.Story) {
      return _ixuwv6na.Story.fromJson(data) as T;
    }
    if (t == _iq4qh1pu.StoryDetails) {
      return _iq4qh1pu.StoryDetails.fromJson(data) as T;
    }
    if (t == _ipprzizc.StoryMedia) {
      return _ipprzizc.StoryMedia.fromJson(data) as T;
    }
    if (t == _iicv6qf0.StorySource) {
      return _iicv6qf0.StorySource.fromJson(data) as T;
    }
    if (t == _ixc1exsr.StoryStatus) {
      return _ixc1exsr.StoryStatus.fromJson(data) as T;
    }
    if (t == _iba40f5y.StoryTranslation) {
      return _iba40f5y.StoryTranslation.fromJson(data) as T;
    }
    if (t == _igewob2j.TranslationResult) {
      return _igewob2j.TranslationResult.fromJson(data) as T;
    }
    if (t == _ir2mn8w1.UserProfile) {
      return _ir2mn8w1.UserProfile.fromJson(data) as T;
    }
    if (t == _isc.getType<_i7nntx7s.AiAssistantResponse?>()) {
      return (data != null
              ? _i7nntx7s.AiAssistantResponse.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ix7of1rp.Bookmark?>()) {
      return (data != null ? _ix7of1rp.Bookmark.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i8kiw42q.Contribution?>()) {
      return (data != null ? _i8kiw42q.Contribution.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ikdggm58.LanguageCode?>()) {
      return (data != null ? _ikdggm58.LanguageCode.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_irb89da8.MediaType?>()) {
      return (data != null ? _irb89da8.MediaType.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i0j16iwz.ModerationLog?>()) {
      return (data != null ? _i0j16iwz.ModerationLog.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iylg05y3.ModerationQueueItem?>()) {
      return (data != null
              ? _iylg05y3.ModerationQueueItem.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i59vp29a.ModerationReviewDetails?>()) {
      return (data != null
              ? _i59vp29a.ModerationReviewDetails.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i4debovv.ModerationStats?>()) {
      return (data != null ? _i4debovv.ModerationStats.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_isaqapjx.Place?>()) {
      return (data != null ? _isaqapjx.Place.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ixuwv6na.Story?>()) {
      return (data != null ? _ixuwv6na.Story.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iq4qh1pu.StoryDetails?>()) {
      return (data != null ? _iq4qh1pu.StoryDetails.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ipprzizc.StoryMedia?>()) {
      return (data != null ? _ipprzizc.StoryMedia.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iicv6qf0.StorySource?>()) {
      return (data != null ? _iicv6qf0.StorySource.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ixc1exsr.StoryStatus?>()) {
      return (data != null ? _ixc1exsr.StoryStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iba40f5y.StoryTranslation?>()) {
      return (data != null ? _iba40f5y.StoryTranslation.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_igewob2j.TranslationResult?>()) {
      return (data != null ? _igewob2j.TranslationResult.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ir2mn8w1.UserProfile?>()) {
      return (data != null ? _ir2mn8w1.UserProfile.fromJson(data) : null) as T;
    }
    if (t == List<_iicv6qf0.StorySource>) {
      return (data as List)
              .map((e) => deserialize<_iicv6qf0.StorySource>(e))
              .toList()
          as T;
    }
    if (t == List<_i0j16iwz.ModerationLog>) {
      return (data as List)
              .map((e) => deserialize<_i0j16iwz.ModerationLog>(e))
              .toList()
          as T;
    }
    if (t == List<_ipprzizc.StoryMedia>) {
      return (data as List)
              .map((e) => deserialize<_ipprzizc.StoryMedia>(e))
              .toList()
          as T;
    }
    if (t == List<_iaadbd53.ModerationQueueItem>) {
      return (data as List)
              .map((e) => deserialize<_iaadbd53.ModerationQueueItem>(e))
              .toList()
          as T;
    }
    if (t == List<_il33bd9p.Place>) {
      return (data as List).map((e) => deserialize<_il33bd9p.Place>(e)).toList()
          as T;
    }
    if (t == List<_iypowva5.Story>) {
      return (data as List).map((e) => deserialize<_iypowva5.Story>(e)).toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_isitujbo.StoryDetails>) {
      return (data as List)
              .map((e) => deserialize<_isitujbo.StoryDetails>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i7nntx7s.AiAssistantResponse => 'AiAssistantResponse',
      _ix7of1rp.Bookmark => 'Bookmark',
      _i8kiw42q.Contribution => 'Contribution',
      _izw8z7ou.Greeting => 'Greeting',
      _ikdggm58.LanguageCode => 'LanguageCode',
      _irb89da8.MediaType => 'MediaType',
      _i0j16iwz.ModerationLog => 'ModerationLog',
      _iylg05y3.ModerationQueueItem => 'ModerationQueueItem',
      _i59vp29a.ModerationReviewDetails => 'ModerationReviewDetails',
      _i4debovv.ModerationStats => 'ModerationStats',
      _isaqapjx.Place => 'Place',
      _ixuwv6na.Story => 'Story',
      _iq4qh1pu.StoryDetails => 'StoryDetails',
      _ipprzizc.StoryMedia => 'StoryMedia',
      _iicv6qf0.StorySource => 'StorySource',
      _ixc1exsr.StoryStatus => 'StoryStatus',
      _iba40f5y.StoryTranslation => 'StoryTranslation',
      _igewob2j.TranslationResult => 'TranslationResult',
      _ir2mn8w1.UserProfile => 'UserProfile',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'traverl_diaries.',
        '',
      );
    }

    switch (data) {
      case _i7nntx7s.AiAssistantResponse():
        return 'AiAssistantResponse';
      case _ix7of1rp.Bookmark():
        return 'Bookmark';
      case _i8kiw42q.Contribution():
        return 'Contribution';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _ikdggm58.LanguageCode():
        return 'LanguageCode';
      case _irb89da8.MediaType():
        return 'MediaType';
      case _i0j16iwz.ModerationLog():
        return 'ModerationLog';
      case _iylg05y3.ModerationQueueItem():
        return 'ModerationQueueItem';
      case _i59vp29a.ModerationReviewDetails():
        return 'ModerationReviewDetails';
      case _i4debovv.ModerationStats():
        return 'ModerationStats';
      case _isaqapjx.Place():
        return 'Place';
      case _ixuwv6na.Story():
        return 'Story';
      case _iq4qh1pu.StoryDetails():
        return 'StoryDetails';
      case _ipprzizc.StoryMedia():
        return 'StoryMedia';
      case _iicv6qf0.StorySource():
        return 'StorySource';
      case _ixc1exsr.StoryStatus():
        return 'StoryStatus';
      case _iba40f5y.StoryTranslation():
        return 'StoryTranslation';
      case _igewob2j.TranslationResult():
        return 'TranslationResult';
      case _ir2mn8w1.UserProfile():
        return 'UserProfile';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AiAssistantResponse') {
      return deserialize<_i7nntx7s.AiAssistantResponse>(data['data']);
    }
    if (dataClassName == 'Bookmark') {
      return deserialize<_ix7of1rp.Bookmark>(data['data']);
    }
    if (dataClassName == 'Contribution') {
      return deserialize<_i8kiw42q.Contribution>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'LanguageCode') {
      return deserialize<_ikdggm58.LanguageCode>(data['data']);
    }
    if (dataClassName == 'MediaType') {
      return deserialize<_irb89da8.MediaType>(data['data']);
    }
    if (dataClassName == 'ModerationLog') {
      return deserialize<_i0j16iwz.ModerationLog>(data['data']);
    }
    if (dataClassName == 'ModerationQueueItem') {
      return deserialize<_iylg05y3.ModerationQueueItem>(data['data']);
    }
    if (dataClassName == 'ModerationReviewDetails') {
      return deserialize<_i59vp29a.ModerationReviewDetails>(data['data']);
    }
    if (dataClassName == 'ModerationStats') {
      return deserialize<_i4debovv.ModerationStats>(data['data']);
    }
    if (dataClassName == 'Place') {
      return deserialize<_isaqapjx.Place>(data['data']);
    }
    if (dataClassName == 'Story') {
      return deserialize<_ixuwv6na.Story>(data['data']);
    }
    if (dataClassName == 'StoryDetails') {
      return deserialize<_iq4qh1pu.StoryDetails>(data['data']);
    }
    if (dataClassName == 'StoryMedia') {
      return deserialize<_ipprzizc.StoryMedia>(data['data']);
    }
    if (dataClassName == 'StorySource') {
      return deserialize<_iicv6qf0.StorySource>(data['data']);
    }
    if (dataClassName == 'StoryStatus') {
      return deserialize<_ixc1exsr.StoryStatus>(data['data']);
    }
    if (dataClassName == 'StoryTranslation') {
      return deserialize<_iba40f5y.StoryTranslation>(data['data']);
    }
    if (dataClassName == 'TranslationResult') {
      return deserialize<_igewob2j.TranslationResult>(data['data']);
    }
    if (dataClassName == 'UserProfile') {
      return deserialize<_ir2mn8w1.UserProfile>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('traverl_diaries', this);
    _iacc.Protocol().registerHostProtocol('traverl_diaries', this);
  }

  @override
  String getModuleName() => 'traverl_diaries';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
