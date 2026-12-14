class Task {
  const Task({
    required this.id,
    required this.title,
    required this.directoryId,
    this.categoryId,
    this.isDone = false,
  });

  final int id;
  final String title;
  final int directoryId;
  final int? categoryId;
  final bool isDone;

  Task copyWith({
    String? title,
    int? directoryId,
    int? categoryId,
    bool clearCategory = false,
    bool? isDone,
  }) {
    return Task(
      id: id,
      title: title ?? this.title,
      directoryId: directoryId ?? this.directoryId,
      categoryId: clearCategory ? null : categoryId ?? this.categoryId,
      isDone: isDone ?? this.isDone,
    );
  }
}
