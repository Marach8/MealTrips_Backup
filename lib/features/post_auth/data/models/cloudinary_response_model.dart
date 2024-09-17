class CloudinaryResponseModel {
  final String assetId;
  final String publicId;
  final int version;
  final String versionId;
  final String signature;
  final int width;
  final int height;
  final String format;
  final String resourceType;
  final DateTime createdAt;
  final List<String> tags;
  final int bytes;
  final String type;
  final String etag;
  final bool placeholder;
  final String url;
  final String secureUrl;
  final String folder;
  final String accessMode;
  final bool existing;
  final String originalFilename;
  final String originalExtension;

  CloudinaryResponseModel({
    required this.assetId,
    required this.publicId,
    required this.version,
    required this.versionId,
    required this.signature,
    required this.width,
    required this.height,
    required this.format,
    required this.resourceType,
    required this.createdAt,
    required this.tags,
    required this.bytes,
    required this.type,
    required this.etag,
    required this.placeholder,
    required this.url,
    required this.secureUrl,
    required this.folder,
    required this.accessMode,
    required this.existing,
    required this.originalFilename,
    required this.originalExtension,
  });

  // Factory method to create an instance from a JSON map
  factory CloudinaryResponseModel.fromJson(Map<String, dynamic> json) {
    return CloudinaryResponseModel(
      assetId: json['asset_id'],
      publicId: json['public_id'],
      version: json['version'],
      versionId: json['version_id'],
      signature: json['signature'],
      width: json['width'],
      height: json['height'],
      format: json['format'],
      resourceType: json['resource_type'],
      createdAt: DateTime.parse(json['created_at']),
      tags: List<String>.from(json['tags']),
      bytes: json['bytes'],
      type: json['type'],
      etag: json['etag'],
      placeholder: json['placeholder'],
      url: json['url'],
      secureUrl: json['secure_url'],
      folder: json['folder'],
      accessMode: json['access_mode'],
      existing: json['existing'],
      originalFilename: json['original_filename'],
      originalExtension: json['original_extension'],
    );
  }

  // Method to convert the instance to JSON
  Map<String, dynamic> toJson() {
    return {
      'asset_id': assetId,
      'public_id': publicId,
      'version': version,
      'version_id': versionId,
      'signature': signature,
      'width': width,
      'height': height,
      'format': format,
      'resource_type': resourceType,
      'created_at': createdAt.toIso8601String(),
      'tags': tags,
      'bytes': bytes,
      'type': type,
      'etag': etag,
      'placeholder': placeholder,
      'url': url,
      'secure_url': secureUrl,
      'folder': folder,
      'access_mode': accessMode,
      'existing': existing,
      'original_filename': originalFilename,
      'original_extension': originalExtension,
    };
  }
}