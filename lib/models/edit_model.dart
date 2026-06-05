class EditData {
  const EditData({
    required this.startSelectedTime,
    required this.endSelectedTime,
    required this.itemSelectedValue,
  });
  final DateTime startSelectedTime;
  final DateTime endSelectedTime;
  final String itemSelectedValue;

  EditData copyWith({
    DateTime? startSelectedTime,
    DateTime? endSelectedTime,
    String? itemSelectedValue,
  }) {
    return EditData(
        startSelectedTime: startSelectedTime ?? this.startSelectedTime,
        endSelectedTime: endSelectedTime ?? this.endSelectedTime,
        itemSelectedValue: itemSelectedValue ?? this.itemSelectedValue);
  }
}
