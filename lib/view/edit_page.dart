import 'dart:math';
import 'package:aggregate/component/base_button.dart';
import 'package:aggregate/component/base_text_field.dart';
import 'package:aggregate/importer.dart';
import 'package:aggregate/notifiers/handle_notifier.dart';
import 'package:flutter_datetime_picker/flutter_datetime_picker.dart';
import 'package:mongo_dart/mongo_dart.dart';

import '../component/base_icon_button.dart';
import '../component/base_text.dart';
import '../notifiers/edit_notifier.dart';
import '../notifiers/report_notifier.dart';

class EditPage extends ConsumerWidget {
  const EditPage(this.partData, this.sectionData, this.id, this.detail,
      this.startTime, this.endTime, this.time, this.item, this.handle,
      {Key? key})
      : super(key: key);
  final String partData;
  final String sectionData;
  final ObjectId id;
  final String detail;
  final String startTime;
  final String endTime;
  final String time;
  final String item;
  final String handle;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final deviceHeight = MediaQuery.of(context).size.height;
    final deviceWidth = MediaQuery.of(context).size.width;
    final editData = ref.watch(editProvider);
    final reportData = ref.watch(reportProvider);
    TextEditingController detailController = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        title: const Text('対応項目の編集'),
      ),
      body: SafeArea(
        child: Container(
          alignment: Alignment.center,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                height: deviceHeight * 0.15,
                width: deviceWidth * 0.85,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black87),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                  BaseText(
                      text: detail.isNotEmpty ? '対応内容：$detail' : '対応内容: $handle',
                      size: 26),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      BaseTextField(
                          keybordType: TextInputType.text,
                          controller: detailController,
                          color: Colors.white,
                          borderColor: Colors.black45,
                          hintText: '対応内容を更新',
                          widthRate: 0.5),
                      const SizedBox(
                        width: 20,
                      ),
                      BaseIconButton(
                        onPressed: () async {
                          final editNotifier = ref.read(editProvider.notifier);
                          final handleNotifier = ref.read(handleProvider.notifier);
                          await editNotifier.updateDetail(
                              context: context,
                              id: id,
                              detail: detailController.text);
                          await handleNotifier.getMalData(
                              section: sectionData,
                              part: partData,
                              date:
                              '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
                              amPm: reportData.amOrPmSelectedValue,
                              shift: reportData.shiftSelectedValue);
                        },
                        widthRate: 0.25,
                        color: Colors.green,
                        text: '対応内容更新',
                        icon: const Icon(Icons.update),
                        heightRate: 0.035,
                      )
                    ],
                  ),
                ],),

              ),
              Container(
                  height: deviceHeight * 0.15,
                  width: deviceWidth * 0.85,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black87),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        BaseText(
                          text:
                          '現状対応開始時間 ${DateTime.parse(startTime).hour}:${DateTime.parse(startTime).minute}:${DateTime.parse(startTime).second}',
                          size: 26,
                        ),
                        Text(
                          '「更新」対応開始時間 ${editData.startSelectedTime.hour}:${editData.startSelectedTime.minute}:${editData.startSelectedTime.second}',
                          style:
                          const TextStyle(fontWeight: FontWeight.bold, fontSize: 26),
                        ),
                        BaseIconButton(
                            onPressed: () {
                              final editNotifier = ref.read(editProvider.notifier);
                              DatePicker.showTimePicker(context,
                                  showTitleActions: true,
                                  showSecondsColumn: true,
                                  onChanged: (date) =>
                                      editNotifier.startTimeChange(date: date),
                                  onConfirm: (date) =>
                                      editNotifier.startTimeChange(date: date),
                                  currentTime: DateTime.now(),
                                  locale: LocaleType.jp);
                            },
                            heightRate: 0.035,
                            widthRate: 0.25,
                            color: Colors.green,
                            text: '開始時間選択',
                            icon: const Icon(Icons.watch)),
                      ],)
              ),
              Container(
                height: deviceHeight * 0.15,
                width: deviceWidth * 0.85,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black87),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      BaseText(
                        text:
                        '現状対応終了時間 ${DateTime.parse(endTime).hour}:${DateTime.parse(endTime).minute}:${DateTime.parse(endTime).second}',
                        size: 26,
                      ),
                      Text(
                        '「更新」対応終了時間 ${editData.endSelectedTime.hour}:${editData.endSelectedTime.minute}:${editData.endSelectedTime.second}',
                        style:
                        const TextStyle(fontWeight: FontWeight.bold, fontSize: 26),
                      ),
                      BaseIconButton(
                          onPressed: () {
                            final editNotifier = ref.read(editProvider.notifier);
                            DatePicker.showTimePicker(context,
                                showTitleActions: true,
                                showSecondsColumn: true,
                                onChanged: (date) =>
                                    editNotifier.endTimeChange(date: date),
                                onConfirm: (date) =>
                                    editNotifier.endTimeChange(date: date),
                                currentTime: DateTime.now(),
                                locale: LocaleType.jp);
                          },
                          heightRate: 0.035,
                          widthRate: 0.25,
                          color: Colors.green,
                          text: '終了時間選択',
                          icon: const Icon(Icons.watch)),
                    ],),
              ),
              Container(
                height: deviceHeight * 0.15,
                width: deviceWidth * 0.85,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black87),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const BaseText(
                        text: '対応時間',
                        size: 26,
                      ),
                      Text(
                        editData.endSelectedTime.isAfter(editData.startSelectedTime)
                            ? (editData.endSelectedTime
                            .difference(editData.startSelectedTime)
                            .inMilliseconds /
                            60000)
                            .toString()
                            .substring(
                            0,
                            min(
                                4,
                                (editData.endSelectedTime
                                    .difference(
                                    editData.startSelectedTime)
                                    .inMilliseconds /
                                    60000)
                                    .toString()
                                    .length))
                            : '${(editData.endSelectedTime
                            .add(const Duration(days: 1))
                            .difference(editData.startSelectedTime)
                            .inMilliseconds /
                            60000)
                            .toString()
                            .substring(
                            0,
                            min(
                                4,
                                (editData.endSelectedTime
                                    .add(const Duration(days: 1))
                                    .difference(
                                    editData.startSelectedTime)
                                    .inMilliseconds /
                                    60000)
                                    .toString()
                                    .length))}分',
                        style: const TextStyle(fontSize: 26),
                      ),
                      BaseIconButton(
                          onPressed: () async {
                            final handleNotifier = ref.read(handleProvider.notifier);
                            final editNotifier = ref.read(editProvider.notifier);
                            if (editData.startSelectedTime == editData.endSelectedTime) {
                              showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return AlertDialog(
                                      title: const Text('対応開始と対応終了が同時刻です。'),
                                      content: const Text('選択をお願いします'),
                                      actions: [
                                        TextButton(
                                          onPressed: () {
                                            Navigator.of(context).pop();
                                          },
                                          child: const Text('OK'),
                                        )
                                      ],
                                    );
                                  });


                            } else {
                              editNotifier.updateStartTime(
                                  context: context,
                                  id: id,
                                  start: editData.startSelectedTime.toString());
                              editNotifier.updateEndTime(
                                  context: context,
                                  id: id,
                                  end: editData.endSelectedTime.toString());
                              editNotifier.updateTime(
                                  context: context,
                                  id: id,
                                  time: editData.endSelectedTime.isAfter(
                                      editData.startSelectedTime)
                                      ? (editData.endSelectedTime
                                      .difference(editData.startSelectedTime)
                                      .inMilliseconds /
                                      60000)
                                      .toString()
                                      .substring(
                                      0,
                                      min(
                                          4,
                                          (editData.endSelectedTime
                                              .difference(
                                              editData.startSelectedTime)
                                              .inMilliseconds /
                                              60000)
                                              .toString()
                                              .length))
                                      : (editData.endSelectedTime
                                      .add(const Duration(days: 1))
                                      .difference(editData.startSelectedTime)
                                      .inMilliseconds /
                                      60000)
                                      .toString()
                                      .substring(
                                      0,
                                      min(
                                          4,
                                          (editData.endSelectedTime
                                              .add(const Duration(days: 1))
                                              .difference(
                                              editData.startSelectedTime)
                                              .inMilliseconds /
                                              60000)
                                              .toString()
                                              .length)));
                              await handleNotifier.getMalData(
                                  section: sectionData,
                                  part: partData,
                                  date:
                                  '${reportData.selectedDate.year}-${reportData
                                      .selectedDate.month}-${reportData.selectedDate
                                      .day}',
                                  amPm: reportData.amOrPmSelectedValue,
                                  shift: reportData.shiftSelectedValue);
                            }
                          },
                          heightRate: 0.035,
                          widthRate: 0.25,
                          color: Colors.green,
                          text: '対応時間更新',
                          icon: const Icon(Icons.update)),
                    ],),
              ),
              Container(
                height: deviceHeight * 0.15,
                width: deviceWidth * 0.85,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black87),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      DropdownButton(
                          icon: const Icon(Icons.arrow_downward),
                          elevation: 16,
                          style: const TextStyle(color: Colors.black87),
                          underline: Container(
                            height: 2,
                            color: Colors.orangeAccent,
                          ),
                          value: reportData.itemSelectedValue,
                          items: const [
                            DropdownMenuItem(value: '未選択', child: Text('対応項目')),
                            DropdownMenuItem(value: '非可動時間', child: Text('非可動時間')),
                            DropdownMenuItem(value: '計画停止', child: Text('計画停止')),
                            DropdownMenuItem(value: '頻発停止', child: Text('頻発停止')),
                            DropdownMenuItem(value: '刃具交換', child: Text('刃具交換')),
                            DropdownMenuItem(value: '品質対応', child: Text('品質対応')),
                            DropdownMenuItem(value: '自主点検・修理', child: Text('自主点検・修理')),
                            DropdownMenuItem(value: '保全修理', child: Text('保全修理')),
                            DropdownMenuItem(value: '待ち', child: Text('待ち')),
                            DropdownMenuItem(value: 'その他', child: Text('その他')),
                          ],
                          onChanged: (String? value) {
                            final reportNotifier = ref.read(reportProvider.notifier);
                            reportNotifier.stateChange(value: value!);
                          }),
                      BaseButton(
                          onPressed: () async {
                            final editNotifier = ref.read(editProvider.notifier);
                            final handleNotifier = ref.read(handleProvider.notifier);
                            await editNotifier.updateItem(
                                context: context,
                                id: id,
                                item: reportData.itemSelectedValue);
                            await handleNotifier.getMalData(
                                section: sectionData,
                                part: partData,
                                date:
                                '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
                                amPm: reportData.amOrPmSelectedValue,
                                shift: reportData.shiftSelectedValue);
                          },
                          widthRate: 0.35,
                          color: Colors.blueAccent,
                          text: '項目更新'),
                    ],),
              ),

              BaseButton(
                  onPressed: () async {
                    final editNotifier = ref.read(editProvider.notifier);
                    final handleNotifier = ref.read(handleProvider.notifier);
                    await editNotifier.deleteData(context: context, id: id);
                    await handleNotifier.getMalData(
                        section: sectionData,
                        part: partData,
                        date:
                            '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
                        amPm: reportData.amOrPmSelectedValue,
                        shift: reportData.shiftSelectedValue);
                    // ignore: use_build_context_synchronously
                    Navigator.pop(context);
                  },
                  widthRate: 0.35,
                  color: Colors.redAccent,
                  text: '削除'),
              const SizedBox(
                height: 30,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
