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
import 'story_media.dart' as _ipprzizc;
import 'story_source.dart' as _iicv6qf0;
import 'user_profile.dart' as _ir2mn8w1;

abstract class StoryDetails
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StoryDetails._({
    required this.story,
    required this.place,
    required this.author,
    required this.media,
    required this.sources,
    required this.isBookmarked,
  });

  factory StoryDetails({
    required _ixuwv6na.Story story,
    required _isaqapjx.Place place,
    required _ir2mn8w1.UserProfile author,
    required List<_ipprzizc.StoryMedia> media,
    required List<_iicv6qf0.StorySource> sources,
    required bool isBookmarked,
  }) = _StoryDetailsImpl;

  factory StoryDetails.fromJson(Map<String, dynamic> jsonSerialization) {
    return StoryDetails(
      story: _iez78v81.Protocol().deserialize<_ixuwv6na.Story>(
        jsonSerialization['story'],
      ),
      place: _iez78v81.Protocol().deserialize<_isaqapjx.Place>(
        jsonSerialization['place'],
      ),
      author: _iez78v81.Protocol().deserialize<_ir2mn8w1.UserProfile>(
        jsonSerialization['author'],
      ),
      media: _iez78v81.Protocol().deserialize<List<_ipprzizc.StoryMedia>>(
        jsonSerialization['media'],
      ),
      sources: _iez78v81.Protocol().deserialize<List<_iicv6qf0.StorySource>>(
        jsonSerialization['sources'],
      ),
      isBookmarked: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isBookmarked'],
      ),
    );
  }

  _ixuwv6na.Story story;

  _isaqapjx.Place place;

  _ir2mn8w1.UserProfile author;

  List<_ipprzizc.StoryMedia> media;

  List<_iicv6qf0.StorySource> sources;

  bool isBookmarked;

  /// Returns a shallow copy of this [StoryDetails]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StoryDetails copyWith({
    _ixuwv6na.Story? story,
    _isaqapjx.Place? place,
    _ir2mn8w1.UserProfile? author,
    List<_ipprzizc.StoryMedia>? media,
    List<_iicv6qf0.StorySource>? sources,
    bool? isBookmarked,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StoryDetails',
      'story': story.toJson(),
      'place': place.toJson(),
      'author': author.toJson(),
      'media': media.toJson(valueToJson: (v) => v.toJson()),
      'sources': sources.toJson(valueToJson: (v) => v.toJson()),
      'isBookmarked': isBookmarked,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StoryDetails',
      'story': story.toJsonForProtocol(),
      'place': place.toJsonForProtocol(),
      'author': author.toJsonForProtocol(),
      'media': media.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'sources': sources.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'isBookmarked': isBookmarked,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _StoryDetailsImpl extends StoryDetails {
  _StoryDetailsImpl({
    required _ixuwv6na.Story story,
    required _isaqapjx.Place place,
    required _ir2mn8w1.UserProfile author,
    required List<_ipprzizc.StoryMedia> media,
    required List<_iicv6qf0.StorySource> sources,
    required bool isBookmarked,
  }) : super._(
         story: story,
         place: place,
         author: author,
         media: media,
         sources: sources,
         isBookmarked: isBookmarked,
       );

  /// Returns a shallow copy of this [StoryDetails]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StoryDetails copyWith({
    _ixuwv6na.Story? story,
    _isaqapjx.Place? place,
    _ir2mn8w1.UserProfile? author,
    List<_ipprzizc.StoryMedia>? media,
    List<_iicv6qf0.StorySource>? sources,
    bool? isBookmarked,
  }) {
    return StoryDetails(
      story: story ?? this.story.copyWith(),
      place: place ?? this.place.copyWith(),
      author: author ?? this.author.copyWith(),
      media: media ?? this.media.map((e0) => e0.copyWith()).toList(),
      sources: sources ?? this.sources.map((e0) => e0.copyWith()).toList(),
      isBookmarked: isBookmarked ?? this.isBookmarked,
    );
  }
}
