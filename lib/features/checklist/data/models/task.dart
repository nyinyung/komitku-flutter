class Task {
  const Task({
    required this.id,
    required this.title,
    required this.directoryId,
    this.isDone = false,
  });

  final int id;
  final String title;
  final int directoryId;
  final bool isDone;

  Task copyWith({String? title, int? directoryId, bool? isDone}) {
    return Task(
      id: id,
      title: title ?? this.title,
      directoryId: directoryId ?? this.directoryId,
      isDone: isDone ?? this.isDone
    );
  }
}
