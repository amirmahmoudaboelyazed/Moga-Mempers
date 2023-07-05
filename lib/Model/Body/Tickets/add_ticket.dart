class AddTicketBody {
  String? typeId;
  String? title;
  String? description;
  List<int>? attachmentsIds;

  AddTicketBody(
      {this.typeId, this.title, this.description, this.attachmentsIds});

  AddTicketBody.fromJson(Map<String, dynamic> json) {
    typeId = json['typeId'];
    title = json['title'];
    description = json['description'];
    attachmentsIds = json['attachmentsIds'].cast<int>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['typeId'] = this.typeId;
    data['title'] = this.title;
    data['description'] = this.description;
    data['attachmentsIds'] = this.attachmentsIds;
    return data;
  }
}
