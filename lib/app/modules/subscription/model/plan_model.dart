class PlanModel {
  final int id;
  final String title;
  final String? description;
  final String amount;
  final int stateId;
  final bool purchased;
  final int typeId;

  PlanModel({
    required this.id,
    required this.title,
    this.description,
    required this.amount,
    required this.stateId,
    required this.purchased,
    required this.typeId,
  });

  factory PlanModel.fromJson(Map<String, dynamic> json) {
    return PlanModel(
      id: json['id'],
      title: json['title'],
      description: json['description'], // make sure the field name matches
      amount: json['amount'],
      stateId: json['state_id'],
      purchased: json['purchased'],
      typeId: json['type_id'],
    );
  }
}
