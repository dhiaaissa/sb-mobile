class QuestionModel {
  final String id;
  final String value;
  final String type;
  final int order;
  final List<Option> options;

  QuestionModel({
    required this.id,
    required this.value,
    required this.type,
    required this.order,
    required this.options,
  });

  factory QuestionModel.fromJson(Map<String, dynamic>? json) {
    var optionsList = (json?['options'] as List)
        .map((optionJson) => Option.fromJson(optionJson))
        .toList();

    return QuestionModel(
      id: json?['id'] ?? null,
      value: json?['value'] ?? null,
      type: json?['type'] ?? null,
      order: json?['order'] ?? null,
      options: optionsList,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'value': value,
      'type': type,
      'order': order,
      'options': options.map((option) => option.toJson()).toList(),
    };
  }
}

class Option {
  final String id;
  final String value;
  final int order;
  final int score;

  Option({
    required this.id,
    required this.value,
    required this.order,
    required this.score,
  });

  factory Option.fromJson(Map<String, dynamic>? json) {
    return Option(
      id: json?['id'] ?? null,
      value: json?['value'] ?? null,
      order: json?['order'] ?? null,
      score: json?['score'] ?? null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'value': value,
      'order': order,
      'score': score,
    };
  }
}
