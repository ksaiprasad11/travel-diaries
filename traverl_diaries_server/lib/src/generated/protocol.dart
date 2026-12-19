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
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'package:traverl_diaries_server/src/generated/moderation_queue_item.dart'
    as _ijqmkh81;
import 'package:traverl_diaries_server/src/generated/place.dart' as _imyts01p;
import 'package:traverl_diaries_server/src/generated/story.dart' as _it2mmzca;
import 'package:traverl_diaries_server/src/generated/story_details.dart'
    as _iwzzwdg1;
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

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_i7nntx7s.AiAssistantResponse>,
          _is.getType<_ix7of1rp.Bookmark>,
          _is.getType<_i8kiw42q.Contribution>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_ikdggm58.LanguageCode>,
          _is.getType<_irb89da8.MediaType>,
          _is.getType<_i0j16iwz.ModerationLog>,
          _is.getType<_iylg05y3.ModerationQueueItem>,
          _is.getType<_i59vp29a.ModerationReviewDetails>,
          _is.getType<_i4debovv.ModerationStats>,
          _is.getType<_isaqapjx.Place>,
          _is.getType<_ixuwv6na.Story>,
          _is.getType<_iq4qh1pu.StoryDetails>,
          _is.getType<_ipprzizc.StoryMedia>,
          _is.getType<_iicv6qf0.StorySource>,
          _is.getType<_ixc1exsr.StoryStatus>,
          _is.getType<_iba40f5y.StoryTranslation>,
          _is.getType<_igewob2j.TranslationResult>,
          _is.getType<_ir2mn8w1.UserProfile>,
          _is.getType<_i7nntx7s.AiAssistantResponse?>,
          _is.getType<_ix7of1rp.Bookmark?>,
          _is.getType<_i8kiw42q.Contribution?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_ikdggm58.LanguageCode?>,
          _is.getType<_irb89da8.MediaType?>,
          _is.getType<_i0j16iwz.ModerationLog?>,
          _is.getType<_iylg05y3.ModerationQueueItem?>,
          _is.getType<_i59vp29a.ModerationReviewDetails?>,
          _is.getType<_i4debovv.ModerationStats?>,
          _is.getType<_isaqapjx.Place?>,
          _is.getType<_ixuwv6na.Story?>,
          _is.getType<_iq4qh1pu.StoryDetails?>,
          _is.getType<_ipprzizc.StoryMedia?>,
          _is.getType<_iicv6qf0.StorySource?>,
          _is.getType<_ixc1exsr.StoryStatus?>,
          _is.getType<_iba40f5y.StoryTranslation?>,
          _is.getType<_igewob2j.TranslationResult?>,
          _is.getType<_ir2mn8w1.UserProfile?>,
          _is.getType<List<_iicv6qf0.StorySource>>,
          _is.getType<List<_i0j16iwz.ModerationLog>>,
          _is.getType<List<_ipprzizc.StoryMedia>>,
          _is.getType<List<_ijqmkh81.ModerationQueueItem>>,
          _is.getType<List<_imyts01p.Place>>,
          _is.getType<List<_it2mmzca.Story>>,
          _is.getType<List<String>>,
          _is.getType<List<_iwzzwdg1.StoryDetails>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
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

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'bookmarks',
      dartName: 'Bookmark',
      schema: 'public',
      module: 'traverl_diaries',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'storyId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'bookmarks_fk_0',
          columns: ['userId'],
          referenceTable: 'user_profiles',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'bookmarks_fk_1',
          columns: ['storyId'],
          referenceTable: 'stories',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'bookmarks_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'storyId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'contributions',
      dartName: 'Contribution',
      schema: 'public',
      module: 'traverl_diaries',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'storyId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'contributorId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'note',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'contributions_fk_0',
          columns: ['storyId'],
          referenceTable: 'stories',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'contributions_fk_1',
          columns: ['contributorId'],
          referenceTable: 'user_profiles',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'contributions_story_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'storyId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'contributions_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'contributorId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'moderation_logs',
      dartName: 'ModerationLog',
      schema: 'public',
      module: 'traverl_diaries',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'storyId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'adminUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'previousStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:StoryStatus',
        ),
        _isp.ColumnDefinition(
          name: 'newStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:StoryStatus',
        ),
        _isp.ColumnDefinition(
          name: 'notes',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'moderation_logs_fk_0',
          columns: ['storyId'],
          referenceTable: 'stories',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'moderation_logs_fk_1',
          columns: ['adminUserId'],
          referenceTable: 'user_profiles',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'moderation_logs_story_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'storyId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'moderation_logs_created_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'places',
      dartName: 'Place',
      schema: 'public',
      module: 'traverl_diaries',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'latitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'longitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'city',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'state',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'places_coords_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'latitude',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'longitude',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'places_category_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'category',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'stories',
      dartName: 'Story',
      schema: 'public',
      module: 'traverl_diaries',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'placeId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'authorId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'content',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'originalLanguage',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:LanguageCode',
          columnDefault: '\'en\'',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:StoryStatus',
          columnDefault: '\'pendingReview\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'stories_fk_0',
          columns: ['placeId'],
          referenceTable: 'places',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'stories_fk_1',
          columns: ['authorId'],
          referenceTable: 'user_profiles',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'stories_place_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'placeId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'stories_author_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authorId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'stories_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'story_media',
      dartName: 'StoryMedia',
      schema: 'public',
      module: 'traverl_diaries',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'storyId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'mediaType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:MediaType',
        ),
        _isp.ColumnDefinition(
          name: 'storagePath',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'caption',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'durationSeconds',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'story_media_fk_0',
          columns: ['storyId'],
          referenceTable: 'stories',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'story_media_story_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'storyId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'story_sources',
      dartName: 'StorySource',
      schema: 'public',
      module: 'traverl_diaries',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'storyId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'url',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'citation',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'permissionNote',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'verifiedById',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'story_sources_fk_0',
          columns: ['storyId'],
          referenceTable: 'stories',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'story_sources_fk_1',
          columns: ['verifiedById'],
          referenceTable: 'user_profiles',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'story_sources_story_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'storyId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'story_translations',
      dartName: 'StoryTranslation',
      schema: 'public',
      module: 'traverl_diaries',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'storyId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'language',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:LanguageCode',
        ),
        _isp.ColumnDefinition(
          name: 'translatedTitle',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'translatedContent',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'story_translations_fk_0',
          columns: ['storyId'],
          referenceTable: 'stories',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'story_translations_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'storyId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'language',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'user_profiles',
      dartName: 'UserProfile',
      schema: 'public',
      module: 'traverl_diaries',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'displayName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'preferredLanguage',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:LanguageCode',
          columnDefault: '\'en\'',
        ),
        _isp.ColumnDefinition(
          name: 'bio',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'isModerator',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'user_profiles_auth_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _is.getType<_i7nntx7s.AiAssistantResponse?>()) {
      return (data != null
              ? _i7nntx7s.AiAssistantResponse.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ix7of1rp.Bookmark?>()) {
      return (data != null ? _ix7of1rp.Bookmark.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i8kiw42q.Contribution?>()) {
      return (data != null ? _i8kiw42q.Contribution.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ikdggm58.LanguageCode?>()) {
      return (data != null ? _ikdggm58.LanguageCode.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_irb89da8.MediaType?>()) {
      return (data != null ? _irb89da8.MediaType.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i0j16iwz.ModerationLog?>()) {
      return (data != null ? _i0j16iwz.ModerationLog.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iylg05y3.ModerationQueueItem?>()) {
      return (data != null
              ? _iylg05y3.ModerationQueueItem.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i59vp29a.ModerationReviewDetails?>()) {
      return (data != null
              ? _i59vp29a.ModerationReviewDetails.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i4debovv.ModerationStats?>()) {
      return (data != null ? _i4debovv.ModerationStats.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_isaqapjx.Place?>()) {
      return (data != null ? _isaqapjx.Place.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ixuwv6na.Story?>()) {
      return (data != null ? _ixuwv6na.Story.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iq4qh1pu.StoryDetails?>()) {
      return (data != null ? _iq4qh1pu.StoryDetails.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ipprzizc.StoryMedia?>()) {
      return (data != null ? _ipprzizc.StoryMedia.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iicv6qf0.StorySource?>()) {
      return (data != null ? _iicv6qf0.StorySource.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ixc1exsr.StoryStatus?>()) {
      return (data != null ? _ixc1exsr.StoryStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iba40f5y.StoryTranslation?>()) {
      return (data != null ? _iba40f5y.StoryTranslation.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_igewob2j.TranslationResult?>()) {
      return (data != null ? _igewob2j.TranslationResult.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ir2mn8w1.UserProfile?>()) {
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
    if (t == List<_ijqmkh81.ModerationQueueItem>) {
      return (data as List)
              .map((e) => deserialize<_ijqmkh81.ModerationQueueItem>(e))
              .toList()
          as T;
    }
    if (t == List<_imyts01p.Place>) {
      return (data as List).map((e) => deserialize<_imyts01p.Place>(e)).toList()
          as T;
    }
    if (t == List<_it2mmzca.Story>) {
      return (data as List).map((e) => deserialize<_it2mmzca.Story>(e)).toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_iwzzwdg1.StoryDetails>) {
      return (data as List)
              .map((e) => deserialize<_iwzzwdg1.StoryDetails>(e))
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
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('traverl_diaries', this);
    _iacs.Protocol().registerHostProtocol('traverl_diaries', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ix7of1rp.Bookmark:
        return _ix7of1rp.Bookmark.t;
      case _i8kiw42q.Contribution:
        return _i8kiw42q.Contribution.t;
      case _i0j16iwz.ModerationLog:
        return _i0j16iwz.ModerationLog.t;
      case _isaqapjx.Place:
        return _isaqapjx.Place.t;
      case _ixuwv6na.Story:
        return _ixuwv6na.Story.t;
      case _ipprzizc.StoryMedia:
        return _ipprzizc.StoryMedia.t;
      case _iicv6qf0.StorySource:
        return _iicv6qf0.StorySource.t;
      case _iba40f5y.StoryTranslation:
        return _iba40f5y.StoryTranslation.t;
      case _ir2mn8w1.UserProfile:
        return _ir2mn8w1.UserProfile.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
