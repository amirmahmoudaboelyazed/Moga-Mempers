class OffersResponse {
  List<Data>? data;
  int? code;
  String? message;

  OffersResponse({this.data, this.code, this.message});

  OffersResponse.fromJson(Map<String, dynamic> json) {
    if (json['Data'] != null) {
      data = <Data>[];
      json['Data'].forEach((v) {
        data!.add(new Data.fromJson(v));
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

class Data {
  int? id;
  String? title;
  String? description;
  String? date;
  List<ImageFile>? imageFile;

  Data({this.id, this.title, this.description, this.date, this.imageFile});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    title = json['Title'];
    description = json['Description'];
    date = json['Date'];
    if (json['ImageFile'] != null) {
      imageFile = <ImageFile>[];
      json['ImageFile'].forEach((v) {
        imageFile!.add(new ImageFile.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['Title'] = this.title;
    data['Description'] = this.description;
    data['Date'] = this.date;
    if (this.imageFile != null) {
      data['ImageFile'] = this.imageFile!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ImageFile {
  String? path;
  String? attachmentId;
  String? userId;

  ImageFile({this.path, this.attachmentId, this.userId});

  ImageFile.fromJson(Map<String, dynamic> json) {
    path = json['Path'];
    attachmentId = json['AttachmentId'];
    userId = json['UserId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Path'] = this.path;
    data['AttachmentId'] = this.attachmentId;
    data['UserId'] = this.userId;
    return data;
  }
}
