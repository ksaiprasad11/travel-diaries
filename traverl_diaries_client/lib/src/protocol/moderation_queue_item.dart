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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:traverl_diaries_client/src/protocol/protocol.dart' as _iez78v81;
import 'place.dart' as _isaqapjx;
import 'story.dart' as _ixuwv6na;
import 'user_profile.dart' as _ir2mn8w1;

abstract class ModerationQueueItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ModerationQueueItem._({
    required this.story,
    required this.place,
    required this.author,
    required this.imageCount,
    required this.audioCount,
    required this.sourceCount,
  });

  factory ModerationQueueItem({
    required _ixuwv6na.Story story,
    required _isaqapjx.Place place,
    required _ir2mn8w1.UserProfile author,
    required int imageCount,
    required int audioCount,
    required int sourceCount,
  }) = _ModerationQueueItemImpl;

  factory ModerationQueueItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return ModerationQueueItem(
      story: _iez78v81.Protocol().deserialize<_ixuwv6na.Story>(
        jsonSerialization['story'],
      ),
      place: _iez78v81.Protocol().deserialize<_isaqapjx.Place>(
        jsonSerialization['place'],
      ),
      author: _iez78v81.Protocol().deserialize<_ir2mn8w1.UserProfile>(
        jsonSerialization['author'],
      ),
      imageCount: jsonSerialization['imageCount'] as int,
      audioCount: jsonSerialization['audioCount'] as int,
      sourceCount: jsonSerialization['sourceCount'] as int,
    );
  }

  _ixuwv6na.Story story;

  _isaqapjx.Place place;

  _ir2mn8w1.UserProfile author;

  int imageCount;

  int audioCount;

  int sourceCount;

  /// Returns a shallow copy of this [ModerationQueueItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ModerationQueueItem copyWith({
    _ixuwv6na.Story? story,
    _isaqapjx.Place? place,
    _ir2mn8w1.UserProfile? author,
    int? imageCount,
    int? audioCount,
    int? sourceCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ModerationQueueItem',
      'story': story.toJson(),
      'place': place.toJson(),
      'author': author.toJson(),
      'imageCount': imageCount,
      'audioCount': audioCount,
      'sourceCount': sourceCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ModerationQueueItem',
      'story': story.toJsonForProtocol(),
      'place': place.toJsonForProtocol(),
      'author': author.toJsonForProtocol(),
      'imageCount': imageCount,
      'audioCount': audioCount,
      'sourceCount': sourceCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ModerationQueueItemImpl extends ModerationQueueItem {
  _ModerationQueueItemImpl({
    required _ixuwv6na.Story story,
    required _isaqapjx.Place place,
    required _ir2mn8w1.UserProfile author,
    required int imageCount,
    required int audioCount,
    required int sourceCount,
  }) : super._(
         story: story,
         place: place,
         author: author,
         imageCount: imageCount,
         audioCount: audioCount,
         sourceCount: sourceCount,
       );

  /// Returns a shallow copy of this [ModerationQueueItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ModerationQueueItem copyWith({
    _ixuwv6na.Story? story,
    _isaqapjx.Place? place,
    _ir2mn8w1.UserProfile? author,
    int? imageCount,
    int? audioCount,
    int? sourceCount,
  }) {
    return ModerationQueueItem(
      story: story ?? this.story.copyWith(),
      place: place ?? this.place.copyWith(),
      author: author ?? this.author.copyWith(),
      imageCount: imageCount ?? this.imageCount,
      audioCount: audioCount ?? this.audioCount,
      sourceCount: sourceCount ?? this.sourceCount,
    );
  }
}
