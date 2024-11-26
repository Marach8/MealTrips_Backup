class PlaceDetailsResponseModel {
  final List<dynamic>? htmlAttributions;
  final Result? result;
  final String? status;

  PlaceDetailsResponseModel({this.htmlAttributions, this.result, this.status});

  factory PlaceDetailsResponseModel.fromJson(Map<String, dynamic> json) {
    return PlaceDetailsResponseModel(
      htmlAttributions: json['html_attributions'] as List<dynamic>?,
      result: json['result'] != null ? Result.fromJson(json['result']) : null,
      status: json['status'] as String?,
    );
  }
}

class Result {
  final List<AddressComponent>? addressComponents;
  final String? adrAddress;
  final String? businessStatus;
  final String? formattedAddress;
  final Geometry? geometry;
  final String? icon;
  final String? iconBackgroundColor;
  final String? iconMaskBaseUri;
  final String? name;
  final String? placeId;
  final PlusCode? plusCode;
  final num? rating;
  final String? reference;
  final List<Review>? reviews;
  final List<String>? types;
  final String? url;
  final int? userRatingsTotal;
  final int? utcOffset;
  final String? vicinity;
  final bool? wheelchairAccessibleEntrance;

  Result({
    this.addressComponents,
    this.adrAddress,
    this.businessStatus,
    this.formattedAddress,
    this.geometry,
    this.icon,
    this.iconBackgroundColor,
    this.iconMaskBaseUri,
    this.name,
    this.placeId,
    this.plusCode,
    this.rating,
    this.reference,
    this.reviews,
    this.types,
    this.url,
    this.userRatingsTotal,
    this.utcOffset,
    this.vicinity,
    this.wheelchairAccessibleEntrance,
  });

  factory Result.fromJson(Map<String, dynamic> json) {
    return Result(
      addressComponents: (json['address_components'] as List<dynamic>?)
          ?.map((e) => AddressComponent.fromJson(e))
          .toList(),
      adrAddress: json['adr_address'] as String?,
      businessStatus: json['business_status'] as String?,
      formattedAddress: json['formatted_address'] as String?,
      geometry: json['geometry'] != null
          ? Geometry.fromJson(json['geometry'])
          : null,
      icon: json['icon'] as String?,
      iconBackgroundColor: json['icon_background_color'] as String?,
      iconMaskBaseUri: json['icon_mask_base_uri'] as String?,
      name: json['name'] as String?,
      placeId: json['place_id'] as String?,
      plusCode: json['plus_code'] != null
          ? PlusCode.fromJson(json['plus_code'])
          : null,
      rating: json['rating'] as num?,
      reference: json['reference'] as String?,
      reviews: (json['reviews'] as List<dynamic>?)
          ?.map((e) => Review.fromJson(e))
          .toList(),
      types: (json['types'] as List<dynamic>?)?.cast<String>(),
      url: json['url'] as String?,
      userRatingsTotal: json['user_ratings_total'] as int?,
      utcOffset: json['utc_offset'] as int?,
      vicinity: json['vicinity'] as String?,
      wheelchairAccessibleEntrance:
          json['wheelchair_accessible_entrance'] as bool?,
    );
  }
}

class AddressComponent {
  final String? longName;
  final String? shortName;
  final List<String>? types;

  AddressComponent({this.longName, this.shortName, this.types});

  factory AddressComponent.fromJson(Map<String, dynamic> json) {
    return AddressComponent(
      longName: json['long_name'] as String?,
      shortName: json['short_name'] as String?,
      types: (json['types'] as List<dynamic>?)?.cast<String>(),
    );
  }
}

class Geometry {
  final Location? location;
  final PLaceViewport? viewport;

  Geometry({this.location, this.viewport});

  factory Geometry.fromJson(Map<String, dynamic> json) {
    return Geometry(
      location: json['location'] != null
          ? Location.fromJson(json['location'])
          : null,
      viewport: json['viewport'] != null
          ? PLaceViewport.fromJson(json['viewport'])
          : null,
    );
  }
}

class Location {
  final double? lat;
  final double? lng;

  Location({this.lat, this.lng});

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      lat: (json['lat'] as num?)?.toDouble(),
      lng: (json['lng'] as num?)?.toDouble(),
    );
  }
}

class PLaceViewport {
  final Location? northeast;
  final Location? southwest;

  PLaceViewport({this.northeast, this.southwest});

  factory PLaceViewport.fromJson(Map<String, dynamic> json) {
    return PLaceViewport(
      northeast: json['northeast'] != null
          ? Location.fromJson(json['northeast'])
          : null,
      southwest: json['southwest'] != null
          ? Location.fromJson(json['southwest'])
          : null,
    );
  }
}

class PlusCode {
  final String? compoundCode;
  final String? globalCode;

  PlusCode({this.compoundCode, this.globalCode});

  factory PlusCode.fromJson(Map<String, dynamic> json) {
    return PlusCode(
      compoundCode: json['compound_code'] as String?,
      globalCode: json['global_code'] as String?,
    );
  }
}

class Review {
  final String? authorName;
  final String? authorUrl;
  final String? language;
  final String? originalLanguage;
  final String? profilePhotoUrl;
  final int? rating;
  final String? relativeTimeDescription;
  final String? text;
  final int? time;
  final bool? translated;

  Review({
    this.authorName,
    this.authorUrl,
    this.language,
    this.originalLanguage,
    this.profilePhotoUrl,
    this.rating,
    this.relativeTimeDescription,
    this.text,
    this.time,
    this.translated,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      authorName: json['author_name'] as String?,
      authorUrl: json['author_url'] as String?,
      language: json['language'] as String?,
      originalLanguage: json['original_language'] as String?,
      profilePhotoUrl: json['profile_photo_url'] as String?,
      rating: json['rating'] as int?,
      relativeTimeDescription: json['relative_time_description'] as String?,
      text: json['text'] as String?,
      time: json['time'] as int?,
      translated: json['translated'] as bool?,
    );
  }
}
