class CharacterModel {
  final String name;
  final String description;
  final String imagePath;
  final String prompt;

  CharacterModel({
    required this.name,
    required this.description,
    required this.imagePath,
    required this.prompt,
  });

  factory CharacterModel.fromJson(Map<String, dynamic> json) {
    return CharacterModel(
      name: json['name'],
      description: json['description'],
      imagePath: json['imagePath'],
      prompt: json['prompt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'imagePath': imagePath,
      'prompt': prompt,
    };
  }
}
