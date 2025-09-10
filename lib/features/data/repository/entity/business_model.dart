class Business {
  final String? businessName;
  final String? businessLocation;
  final String? contactNumber;

  Business({this.businessName, this.businessLocation, this.contactNumber});

  factory Business.fromJson(Map<String, dynamic> json) {
    return Business(
      businessName: json['biz_name'] as String?,
      businessLocation: json['bss_location'] as String?,
      contactNumber: json['contct_no'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'biz_name': businessName,
      'bss_location': businessLocation,
      'contct_no': contactNumber,
    };
  }
}
