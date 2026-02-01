import 'package:json_annotation/json_annotation.dart';

part 'order_entity.g.dart';

enum OrderStatus {
  @JsonValue('pending')
  pending,
  @JsonValue('accepted')
  accepted,
  @JsonValue('in_progress')
  inProgress,
  @JsonValue('pending_payment')
  pendingPayment,
  @JsonValue('completed')
  completed,
  @JsonValue('rated')
  rated,
  @JsonValue('disputed')
  disputed,
  @JsonValue('cancelled')
  cancelled,
}

enum ServiceType {
  @JsonValue('hourly')
  hourly,
  @JsonValue('deep')
  deep,
  @JsonValue('maintenance')
  maintenance,
  @JsonValue('annual')
  annual,
  @JsonValue('organizing')
  organizing,
}

@JsonSerializable()
class Order {
  final String id;
  final String orderNumber;
  final String clientId;
  final String? workerId;
  final OrderStatus status;
  final ServiceType serviceType;
  final ServiceDetails serviceDetails;
  final Pricing pricing;
  final PaymentInfo? payment;
  final ServiceLog serviceLog;
  final RecordingInfo? recording;
  final ReviewInfo? review;
  final DisputeInfo? dispute;
  final DateTime createdAt;
  final DateTime updatedAt;

  Order({
    required this.id,
    required this.orderNumber,
    required this.clientId,
    this.workerId,
    required this.status,
    required this.serviceType,
    required this.serviceDetails,
    required this.pricing,
    this.payment,
    required this.serviceLog,
    this.recording,
    this.review,
    this.dispute,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);
  Map<String, dynamic> toJson() => _$OrderToJson(this);

  String get statusText {
    switch (status) {
      case OrderStatus.pending:
        return '待接單';
      case OrderStatus.accepted:
        return '已接單';
      case OrderStatus.inProgress:
        return '服務中';
      case OrderStatus.pendingPayment:
        return '待付款';
      case OrderStatus.completed:
        return '已完成';
      case OrderStatus.rated:
        return '已評價';
      case OrderStatus.disputed:
        return '爭議中';
      case OrderStatus.cancelled:
        return '已取消';
    }
  }

  String get serviceTypeText {
    switch (serviceType) {
      case ServiceType.hourly:
        return '鐘點清潔';
      case ServiceType.deep:
        return '深度清潔';
      case ServiceType.maintenance:
        return '定期保養';
      case ServiceType.annual:
        return '大掃除';
      case ServiceType.organizing:
        return '收納整理';
    }
  }
}

@JsonSerializable()
class ServiceDetails {
  final String address;
  final double latitude;
  final double longitude;
  final DateTime scheduledDate;
  final String scheduledTime;
  final int estimatedHours;
  final int? actualHours;
  final String? specialInstructions;
  final List<String>? photos;

  ServiceDetails({
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.scheduledDate,
    required this.scheduledTime,
    required this.estimatedHours,
    this.actualHours,
    this.specialInstructions,
    this.photos,
  });

  factory ServiceDetails.fromJson(Map<String, dynamic> json) =>
      _$ServiceDetailsFromJson(json);
  Map<String, dynamic> toJson() => _$ServiceDetailsToJson(this);
}

@JsonSerializable()
class Pricing {
  final double basePrice;
  final List<ExtraOption> extraOptions;
  final double serviceFee;
  final double totalAmount;

  Pricing({
    required this.basePrice,
    this.extraOptions = const [],
    required this.serviceFee,
    required this.totalAmount,
  });

  factory Pricing.fromJson(Map<String, dynamic> json) => _$PricingFromJson(json);
  Map<String, dynamic> toJson() => _$PricingToJson(this);
}

@JsonSerializable()
class ExtraOption {
  final String id;
  final String name;
  final double price;

  ExtraOption({
    required this.id,
    required this.name,
    required this.price,
  });

  factory ExtraOption.fromJson(Map<String, dynamic> json) =>
      _$ExtraOptionFromJson(json);
  Map<String, dynamic> toJson() => _$ExtraOptionToJson(this);
}

@JsonSerializable()
class PaymentInfo {
  final String method;
  final String? transactionId;
  final DateTime? paidAt;
  final String? paymentProof;

  PaymentInfo({
    required this.method,
    this.transactionId,
    this.paidAt,
    this.paymentProof,
  });

  factory PaymentInfo.fromJson(Map<String, dynamic> json) =>
      _$PaymentInfoFromJson(json);
  Map<String, dynamic> toJson() => _$PaymentInfoToJson(this);
}

@JsonSerializable()
class ServiceLog {
  final DateTime? acceptedAt;
  final DateTime? arrivedAt;
  final DateTime? startedAt;
  final DateTime? completedAt;
  final List<GpsPoint> gpsTrack;

  ServiceLog({
    this.acceptedAt,
    this.arrivedAt,
    this.startedAt,
    this.completedAt,
    this.gpsTrack = const [],
  });

  factory ServiceLog.fromJson(Map<String, dynamic> json) =>
      _$ServiceLogFromJson(json);
  Map<String, dynamic> toJson() => _$ServiceLogToJson(this);
}

@JsonSerializable()
class GpsPoint {
  final double lat;
  final double lng;
  final DateTime timestamp;

  GpsPoint({
    required this.lat,
    required this.lng,
    required this.timestamp,
  });

  factory GpsPoint.fromJson(Map<String, dynamic> json) =>
      _$GpsPointFromJson(json);
  Map<String, dynamic> toJson() => _$GpsPointToJson(this);
}

@JsonSerializable()
class RecordingInfo {
  final bool enabled;
  final bool consentGiven;
  final String? url;
  final int? duration;

  RecordingInfo({
    this.enabled = false,
    this.consentGiven = false,
    this.url,
    this.duration,
  });

  factory RecordingInfo.fromJson(Map<String, dynamic> json) =>
      _$RecordingInfoFromJson(json);
  Map<String, dynamic> toJson() => _$RecordingInfoToJson(this);
}

@JsonSerializable()
class ReviewInfo {
  final double clientRating;
  final String? clientComment;
  final DateTime clientReviewedAt;
  final double? workerRating;
  final String? workerComment;
  final DateTime? workerReviewedAt;

  ReviewInfo({
    required this.clientRating,
    this.clientComment,
    required this.clientReviewedAt,
    this.workerRating,
    this.workerComment,
    this.workerReviewedAt,
  });

  factory ReviewInfo.fromJson(Map<String, dynamic> json) =>
      _$ReviewInfoFromJson(json);
  Map<String, dynamic> toJson() => _$ReviewInfoToJson(this);
}

@JsonSerializable()
class DisputeInfo {
  final String reason;
  final String description;
  final List<String> evidence;
  final String status;
  final String? resolution;
  final DateTime? resolvedAt;

  DisputeInfo({
    required this.reason,
    required this.description,
    this.evidence = const [],
    required this.status,
    this.resolution,
    this.resolvedAt,
  });

  factory DisputeInfo.fromJson(Map<String, dynamic> json) =>
      _$DisputeInfoFromJson(json);
  Map<String, dynamic> toJson() => _$DisputeInfoToJson(this);
}
