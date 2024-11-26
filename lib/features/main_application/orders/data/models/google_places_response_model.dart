class GooglePlacesResponseModel {
  final List<Prediction>? predictions;
  final String? status;

  GooglePlacesResponseModel({this.predictions, this.status});

  factory GooglePlacesResponseModel.fromJson(Map<String, dynamic> json) {
    return GooglePlacesResponseModel(
      predictions: (json['predictions'] as List<dynamic>?)
          ?.map((item) => Prediction.fromJson(item))
          .toList(),
      status: json['status'] as String?,
    );
  }
}

class Prediction {
  final String? description;
  final List<MatchedSubstring>? matchedSubstrings;
  final String? placeId;
  final String? reference;
  final StructuredFormatting? structuredFormatting;
  final List<Term>? terms;
  final List<String>? types;

  Prediction({
    this.description,
    this.matchedSubstrings,
    this.placeId,
    this.reference,
    this.structuredFormatting,
    this.terms,
    this.types,
  });

  factory Prediction.fromJson(Map<String, dynamic> json) {
    return Prediction(
      description: json['description'] as String?,
      matchedSubstrings: (json['matched_substrings'] as List<dynamic>?)
          ?.map((item) => MatchedSubstring.fromJson(item))
          .toList(),
      placeId: json['place_id'] as String?,
      reference: json['reference'] as String?,
      structuredFormatting: json['structured_formatting'] != null
          ? StructuredFormatting.fromJson(json['structured_formatting'])
          : null,
      terms: (json['terms'] as List<dynamic>?)
          ?.map((item) => Term.fromJson(item))
          .toList(),
      types: (json['types'] as List<dynamic>?)?.cast<String>(),
    );
  }
}

class MatchedSubstring {
  final int? length;
  final int? offset;

  MatchedSubstring({this.length, this.offset});

  factory MatchedSubstring.fromJson(Map<String, dynamic> json) {
    return MatchedSubstring(
      length: json['length'] as int?,
      offset: json['offset'] as int?,
    );
  }
}

class StructuredFormatting {
  final String? mainText;
  final List<MatchedSubstring>? mainTextMatchedSubstrings;
  final String? secondaryText;

  StructuredFormatting({
    this.mainText,
    this.mainTextMatchedSubstrings,
    this.secondaryText,
  });

  factory StructuredFormatting.fromJson(Map<String, dynamic> json) {
    return StructuredFormatting(
      mainText: json['main_text'] as String?,
      mainTextMatchedSubstrings:
          (json['main_text_matched_substrings'] as List<dynamic>?)
              ?.map((item) => MatchedSubstring.fromJson(item))
              .toList(),
      secondaryText: json['secondary_text'] as String?,
    );
  }
}

class Term {
  final int? offset;
  final String? value;

  Term({this.offset, this.value});

  factory Term.fromJson(Map<String, dynamic> json) {
    return Term(
      offset: json['offset'] as int?,
      value: json['value'] as String?,
    );
  }
}
