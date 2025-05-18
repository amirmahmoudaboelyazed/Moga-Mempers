class GoldenPointsCreditResponse {
  List<GoldenPointsData>? data;
  int? code;
  String? message;

  GoldenPointsCreditResponse({this.data, this.code, this.message});

  GoldenPointsCreditResponse.fromJson(Map<String, dynamic> json) {
    if (json['Data'] != null) {
      data = <GoldenPointsData>[];
      json['Data'].forEach((v) {
        data!.add(new GoldenPointsData.fromJson(v));
      });
    }
    code = json['Code'];
    message = json['Message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['Data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['Code'] = this.code;
    data['Message'] = this.message;
    return data;
  }
}

class GoldenPointsData {
  int? pointsOffersId;
  double? goldenPointsCredit;
  String? pointsOffersName;
  double? offerNumberOfPoints;
  List<Allcategories>? allcategories;

  GoldenPointsData(
      {this.pointsOffersId,
        this.goldenPointsCredit,
        this.pointsOffersName,
        this.offerNumberOfPoints,
        this.allcategories});

  GoldenPointsData.fromJson(Map<String, dynamic> json) {
    pointsOffersId = json['PointsOffersId'];
    goldenPointsCredit = json['GoldenPointsCredit'];
    pointsOffersName = json['PointsOffersName'];
    offerNumberOfPoints = json['OfferNumberOfPoints'];
    if (json['Allcategories'] != null) {
      allcategories = <Allcategories>[];
      json['Allcategories'].forEach((v) {
        allcategories!.add(new Allcategories.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['PointsOffersId'] = this.pointsOffersId;
    data['GoldenPointsCredit'] = this.goldenPointsCredit;
    data['PointsOffersName'] = this.pointsOffersName;
    data['OfferNumberOfPoints'] = this.offerNumberOfPoints;
    if (this.allcategories != null) {
      data['Allcategories'] =
          this.allcategories!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Allcategories {
  int? id;
  String? category;
  double? amount;
  int? numberOfPoints;

  Allcategories({this.id, this.category, this.amount, this.numberOfPoints});

  Allcategories.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    category = json['Category'];
    amount = json['Amount'];
    numberOfPoints = json['NumberOfPoints'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['Category'] = this.category;
    data['Amount'] = this.amount;
    data['NumberOfPoints'] = this.numberOfPoints;
    return data;
  }
}
