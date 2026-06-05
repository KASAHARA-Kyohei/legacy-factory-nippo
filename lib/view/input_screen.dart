import 'package:aggregate/component/base_button.dart';
import 'package:aggregate/component/base_icon_button.dart';
import 'package:aggregate/component/base_text.dart';
import 'package:aggregate/component/base_text_field.dart';
import 'package:aggregate/component/dropdown_list/handle_dropdown.dart';
import 'package:aggregate/component/dropdown_list/machine_dropdown.dart';
import 'package:aggregate/component/report/cumulative_production_count.dart';
import 'package:aggregate/component/report/day_amdate_list.dart';
import 'package:aggregate/component/report/day_pmdate_list.dart';
import 'package:aggregate/component/report/report_screen.dart';
import 'package:aggregate/notifiers/cumulative_production_notifier.dart';
import 'package:aggregate/notifiers/dropdown_notifier.dart';
import 'package:aggregate/notifiers/handle_notifier.dart';
import 'package:aggregate/notifiers/part_notifier.dart';
import 'package:aggregate/notifiers/report_notifier.dart';
import 'package:flutter_datetime_picker/flutter_datetime_picker.dart';
import '../component/dropdown_list/column_dropdown.dart';
import '../component/report/cumulative_production_count2.dart';
import '../component/report/cumulative_production_count3.dart';
import '../component/report/cumulative_production_count4.dart';
import '../component/report/cumulative_production_count5.dart';
import '../component/report/day_amproduction_volume_list.dart';
import '../component/report/day_pmproduction_volume_list.dart';
import '../importer.dart';

class InputScreen extends ConsumerWidget {
  const InputScreen(
      this.sectionData, this.partData, this.ctData, this.utilizationData,
      {Key? key})
      : super(key: key);
  final String sectionData;
  final String partData;

  final String ctData;
  final String utilizationData;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reportData = ref.watch(reportProvider);
    final dropdownData = ref.watch(dropdownProvider);
    final cumulativeData = ref.watch(cumulativeProvider);
    final partDataProvider = ref.watch(partProvider);
    final handleData = ref.watch(handleProvider);
    TextEditingController detailController = TextEditingController();

    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Container(
            alignment: Alignment.center,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                const SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    BaseText(
                      text: 'ライン名　【$partData】',
                      size: 16,
                    ),
                    const SizedBox(
                      width: 30,
                    ),
                    ElevatedButton(
                      // Todo:async注意！忘れると動作順番入れ替わる！
                      onPressed: () async {
                        final reportNotifier =
                            ref.read(reportProvider.notifier);
                        final handleNotifier =
                            ref.read(handleProvider.notifier);
                        final DateTime? picked = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2020),
                          lastDate: DateTime(2025),
                        );

                        if (picked != null) {
                          // このif文の中で情報ゲットを行う
                          final selectedYear = picked.year;
                          final selectedMonth = picked.month;
                          final selectedDay = picked.day;
                          final selectedFromatDate =
                              '$selectedYear-$selectedMonth-$selectedDay';

                          reportNotifier.changeSelectedDate(picked);
                          await handleNotifier.getMalData(
                              section: sectionData,
                              part: partData,
                              date: selectedFromatDate,
                              shift: reportData.shiftSelectedValue,
                              amPm: reportData.amOrPmSelectedValue);
                        }
                      },
                      child: const Text('日付選択'),
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                    BaseText(
                      text:
                          '''入力日: ${reportData.selectedDate.year}/${reportData.selectedDate.month}/${reportData.selectedDate.day}''',
                      size: 16,
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                    DropdownButton(
                        value: reportData.shiftSelectedValue,
                        items: const [
                          DropdownMenuItem(
                              value: 'A',
                              child: BaseText(
                                text: 'A',
                                size: 20,
                              )),
                          DropdownMenuItem(
                              value: 'B',
                              child: BaseText(
                                text: 'B',
                                size: 20,
                              )),
                          DropdownMenuItem(
                              value: 'C',
                              child: BaseText(
                                text: 'C',
                                size: 20,
                              )),
                        ],
                        onChanged: (String? value) async {
                          final reportNotifier =
                              ref.read(reportProvider.notifier);
                          final handleNotifier =
                              ref.read(handleProvider.notifier);
                          await reportNotifier.shiftChange(value: value!);
                          await handleNotifier.getMalData(
                              section: sectionData,
                              part: partData,
                              date:
                                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
                              shift: value,
                              amPm: reportData.amOrPmSelectedValue);
                        }),
                    const BaseText(text: 'シフト', size: 20),
                    const SizedBox(
                      width: 20,
                    ),
                    DropdownButton(
                        value: reportData.amOrPmSelectedValue,
                        items: const [
                          DropdownMenuItem(
                              value: '昼', child: BaseText(text: '昼', size: 20)),
                          DropdownMenuItem(
                              value: '夜', child: BaseText(text: '夜', size: 20)),
                        ],
                        onChanged: (String? value) async {
                          final reportNotifier =
                              ref.read(reportProvider.notifier);
                          final handleNotifier =
                              ref.read(handleProvider.notifier);
                          await reportNotifier.amPmChange(value: value!);
                          await handleNotifier.getMalData(
                              section: sectionData,
                              part: partData,
                              date:
                                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
                              shift: reportData.shiftSelectedValue,
                              amPm: value);
                        }),
                    const SizedBox(
                      width: 20,
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const BaseText(text: 'サイクル', size: 20),
                    const SizedBox(
                      width: 20,
                    ),
                    BaseText(text: ctData, size: 20),
                    const SizedBox(
                      width: 50,
                    ),
                    BaseText(
                      text: '目標稼働率  ${(double.parse(utilizationData)) * 100}%',
                      size: 20,
                    ),
                    const SizedBox(
                      width: 200,
                    ),
                    const BaseText(
                      text: '作業者',
                      size: 20,
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                    BaseTextField(
                        keybordType: TextInputType.text,
                        controller: reportData.humanController,
                        color: Colors.white,
                        borderColor: Colors.black45,
                        hintText: '作業者名',
                        widthRate: 0.2),
                    const SizedBox(
                      width: 20,
                    )
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const BaseText(
                      text: '担当リリーフ',
                      size: 20,
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                    BaseTextField(
                        keybordType: TextInputType.text,
                        controller: reportData.humanHelperController,
                        color: Colors.white,
                        borderColor: Colors.black45,
                        hintText: '作業者名',
                        widthRate: 0.2),
                    const SizedBox(
                      width: 20,
                    )
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    BaseIconButton(
                        onPressed: () async {
                          final cumulativeNotifier =
                              ref.read(cumulativeProvider.notifier);
                          await cumulativeNotifier.sendCumulativeData(
                            section: sectionData,
                            part: partData,
                            date:
                                '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
                            shift: reportData.shiftSelectedValue,
                            amPm: reportData.amOrPmSelectedValue,
                            firstController:
                                cumulativeData.firstController.text,
                            secondController:
                                cumulativeData.secondController.text,
                            thirdController:
                                cumulativeData.thirdController.text,
                            fourthController:
                                cumulativeData.fourthController.text,
                            firstOverController:
                                cumulativeData.firstOverController.text,
                            secondOverController:
                                cumulativeData.secondOverController.text,
                            thirdOverController:
                                cumulativeData.thirdOverController.text,
                            // 2列目
                            firstController2:
                                cumulativeData.firstController2.text,
                            secondController2:
                                cumulativeData.secondController2.text,
                            thirdController2:
                                cumulativeData.thirdController2.text,
                            fourthController2:
                                cumulativeData.fourthController2.text,
                            firstOverController2:
                                cumulativeData.firstOverController2.text,
                            secondOverController2:
                                cumulativeData.secondOverController2.text,
                            thirdOverController2:
                                cumulativeData.thirdOverController2.text,
                            // 3列目
                            firstController3:
                                cumulativeData.firstController3.text,
                            secondController3:
                                cumulativeData.secondController3.text,
                            thirdController3:
                                cumulativeData.thirdController3.text,
                            fourthController3:
                                cumulativeData.fourthController3.text,
                            firstOverController3:
                                cumulativeData.firstOverController3.text,
                            secondOverController3:
                                cumulativeData.secondOverController3.text,
                            thirdOverController3:
                                cumulativeData.thirdOverController3.text,
                            // 4列目
                            firstController4:
                                cumulativeData.firstController4.text,
                            secondController4:
                                cumulativeData.secondController4.text,
                            thirdController4:
                                cumulativeData.thirdController4.text,
                            fourthController4:
                                cumulativeData.fourthController4.text,
                            firstOverController4:
                                cumulativeData.firstOverController4.text,
                            secondOverController4:
                                cumulativeData.secondOverController4.text,
                            thirdOverController4:
                                cumulativeData.thirdOverController4.text,
                            // 5列目
                            firstController5:
                                cumulativeData.firstController5.text,
                            secondController5:
                                cumulativeData.secondController5.text,
                            thirdController5:
                                cumulativeData.thirdController5.text,
                            fourthController5:
                                cumulativeData.fourthController5.text,
                            firstOverController5:
                                cumulativeData.firstOverController5.text,
                            secondOverController5:
                                cumulativeData.secondOverController5.text,
                            thirdOverController5:
                                cumulativeData.thirdOverController5.text,
                            context: context,
                          );
                        },
                        heightRate: 0.03,
                        widthRate: 0.12,
                        color: Colors.redAccent,
                        text: '累計加工数送信',
                        icon: const Icon(Icons.send_rounded),
                    fontSize: 10,),
                    const SizedBox(
                      width: 20,
                    ),
                    BaseIconButton(
                      onPressed: () async {
                        final cumulativeNotifier =
                            ref.read(cumulativeProvider.notifier);
                        final reportNotifier =
                            ref.read(reportProvider.notifier);

                        // 累計データを取得して待機
                        await cumulativeNotifier.getCumulativeData(
                          section: sectionData,
                          part: partData,
                          date:
                              '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
                          shift: reportData.shiftSelectedValue,
                          amPm: reportData.amOrPmSelectedValue,
                          context: context,
                        );

                        // 作業者データを取得して待機
                        await reportNotifier.getHumanData(
                          section: sectionData,
                          part: partData,
                          date:
                              '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
                          shift: reportData.shiftSelectedValue,
                          amPm: reportData.amOrPmSelectedValue,
                        );
                      },
                      heightRate: 0.03,
                      widthRate: 0.12,
                      color: Colors.green,
                      text: '累計加工数受信',
                      icon: const Icon(Icons.arrow_circle_down_sharp),
                      fontSize: 10,
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                    BaseText(
                        text:
                            '作業開始時間 ${reportData.factoryStartTime.toString().substring(10, 16)}',
                        size: 20),
                    const SizedBox(
                      width: 10,
                    ),
                    BaseIconButton(
                        onPressed: () {
                          final reportNotifier =
                              ref.read(reportProvider.notifier);
                          DatePicker.showTimePicker(context,
                              showTitleActions: true,
                              showSecondsColumn: true,
                              // onChanged: (date) =>
                              //     reportNotifier.factoryStartTime(date: date),
                              onConfirm: (date) =>
                                  reportNotifier.factoryStartTime(date: date),
                              currentTime: DateTime.now(),
                              locale: LocaleType.jp);
                        },
                        heightRate: 0.03,
                        widthRate: 0.15,
                        color: Colors.orangeAccent,
                        text: '作業開始選択',
                        icon: const Icon(Icons.access_alarm)),
                    const SizedBox(
                      width: 18,
                    ),
                  ],
                ),
                // 対応項目表と名前欄との間
                const SizedBox(
                  height: 17,
                ),
                // 対応項目表示ビューを作成
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    DayAmDateList(sectionData, partData),
                    DayPmDateList(sectionData, partData),
                    const SizedBox(
                      width: 10,
                    ),
                    DayAmProductionVolumeList(
                        sectionData, partData, ctData, utilizationData),
                    DayPmProductionVolumeList(
                        sectionData, partData, ctData, utilizationData),
                    const SizedBox(
                      width: 10,
                    ),
                    CumulativeProductionCount(
                        partData, sectionData, ctData, utilizationData),
                    CumulativeProductionCount2(
                        partData, sectionData, ctData, utilizationData),
                    CumulativeProductionCount3(
                        partData, sectionData, ctData, utilizationData),
                    CumulativeProductionCount4(
                        partData, sectionData, ctData, utilizationData),
                    CumulativeProductionCount5(
                        partData, sectionData, ctData, utilizationData),
                    const SizedBox(
                      width: 10,
                    ),
                    ReportScreen(sectionData, partData),
                  ],
                ),
                // Todo:出力確認用ボタン！消し忘れ注意！
                const BaseText(text: '対応内容記入欄', size: 23),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(
                      width: 10,
                    ),
                    BaseText(
                      text:
                          '開始: ${reportData.startSelectedTime.hour}:${reportData.startSelectedTime.minute}:${reportData.startSelectedTime.second}',
                      size: 12,
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    ElevatedButton(
                      onPressed: () {
                        final reportNotifier =
                            ref.read(reportProvider.notifier);
                        DatePicker.showTimePicker(context,
                            showTitleActions: true,
                            showSecondsColumn: true,
                            onChanged: (date) =>
                                reportNotifier.startTimeChange(date: date),
                            onConfirm: (date) =>
                                reportNotifier.startTimeChange(date: date),
                            currentTime: DateTime.now(),
                            locale: LocaleType.jp);
                      },
                      child: const Text('時刻選択'),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    BaseText(
                      text:
                          '終了: ${reportData.endSelectedTime.hour}:${reportData.endSelectedTime.minute}:${reportData.endSelectedTime.second}',
                      size: 12,
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    ElevatedButton(
                      onPressed: () {
                        final reportNotifier =
                            ref.read(reportProvider.notifier);
                        DatePicker.showTimePicker(context,
                            showTitleActions: true,
                            showSecondsColumn: true,
                            onChanged: (date) =>
                                reportNotifier.endTimeChange(date: date),
                            onConfirm: (date) =>
                                reportNotifier.endTimeChange(date: date),
                            currentTime: DateTime.now(),
                            locale: LocaleType.jp);
                      },
                      child: const Text('時刻選択'),
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                    const BaseText(text: '終了未', size: 12),
                    Checkbox(
                        value: handleData.notCheckEnd,
                        onChanged: (newValue) {
                          final handleNotifier =
                              ref.read(handleProvider.notifier);
                          handleNotifier.toggleCheckbox(newValue!);
                        }),
                    BaseText(
                        text:
                            '作業終了 ${reportData.factoryEndTime.toString().substring(10, 16)}',
                        size: 12),
                    const SizedBox(
                      width: 10,
                    ),
                    BaseIconButton(
                        onPressed: () {
                          final reportNotifier =
                              ref.read(reportProvider.notifier);
                          DatePicker.showTimePicker(context,
                              showTitleActions: true,
                              showSecondsColumn: true,
                              // onChanged: (date) =>
                              //     reportNotifier.factoryStartTime(date: date),
                              onConfirm: (date) =>
                                  reportNotifier.factoryEndTime(date: date),
                              currentTime: DateTime.now(),
                              locale: LocaleType.jp);
                        },
                        heightRate: 0.03,
                        widthRate: 0.15,
                        color: Colors.indigoAccent,
                        text: '作業終了選択',
                        icon: const Icon(Icons.access_alarm)),
                  ],
                ),
                Row(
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
                          DropdownMenuItem(
                              value: '非可動時間', child: Text('非可動時間')),
                          DropdownMenuItem(value: '計画停止', child: Text('計画停止')),
                          DropdownMenuItem(value: '頻発停止', child: Text('頻発停止')),
                          DropdownMenuItem(value: '刃具交換', child: Text('刃具交換')),
                          DropdownMenuItem(value: '品質対応', child: Text('品質対応')),
                          DropdownMenuItem(
                              value: '自主点検・修理', child: Text('自主点検・修理')),
                          DropdownMenuItem(value: '保全修理', child: Text('保全修理')),
                          DropdownMenuItem(value: '待ち', child: Text('待ち')),
                          DropdownMenuItem(value: 'その他', child: Text('その他')),
                        ],
                        onChanged: (String? value) async {
                          final reportNotifier =
                              ref.read(reportProvider.notifier);
                          final dropNotifier =
                              ref.read(dropdownProvider.notifier);
                          await dropNotifier.setSelectedHandle('未選択');
                          await reportNotifier.stateChange(value: value!);
                          await dropNotifier.getHandleData(
                              section: sectionData,
                              part: partData,
                              value: value);
                        }),
                    const SizedBox(
                      width: 20,
                    ),
                    Row(
                      children: [
                        MachineDropdown(
                            dropdownData: dropdownData,
                            sectionData: sectionData,
                            partList: partData),
                      ],
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                    Row(
                      children: [
                        HandleDropdown(
                            dropdownData: dropdownData,
                            sectionData: sectionData,
                            partList: partData),
                      ],
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                    const ColumnDropdownData(),
                    const SizedBox(
                      width: 20,
                    ),
                    // Todo:ここに時間選択　03:30〜03:55のようにする
                    BaseTextField(
                        keybordType: TextInputType.text,
                        controller: detailController,
                        color: Colors.white,
                        borderColor: Colors.black45,
                        hintText: 'プルダウン項目外入力',
                        widthRate: 0.2),
                    const SizedBox(
                      width: 20,
                    ),
                    BaseButton(
                        onPressed: () async {
                          if (reportData.itemSelectedValue == '未選択') {
                            showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return AlertDialog(
                                    title: const Text('対応項目が未選択です'),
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
                          } else if (dropdownData.selectedMachine == '未選択') {
                            showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return AlertDialog(
                                    title: const Text('設備選択項目が未選択です'),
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
                          } else if (partDataProvider.processSelectedValue == '未選択') {
                            showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return AlertDialog(
                                    title: const Text('セルと型式の項目が未選択です'),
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
                          }
                          else {
                            final handleNotifier =
                                ref.read(handleProvider.notifier);
                            // 項目送信関数
                            await handleNotifier.sendHandleData(
                              context: context,
                              sectionData: sectionData,
                              partData: partData,
                              date:
                                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
                              amPm: reportData.amOrPmSelectedValue,
                              shift: reportData.shiftSelectedValue,
                              time: handleData.notCheckEnd == true ||
                                      reportData.startSelectedTime ==
                                          reportData.endSelectedTime
                                  ? '0'
                                  : reportData.endSelectedTime
                                          .isAfter(reportData.startSelectedTime)
                                      ? (reportData.endSelectedTime
                                                  .difference(reportData
                                                      .startSelectedTime)
                                                  .inMilliseconds /
                                              60000)
                                          .toStringAsFixed(2)
                                          .toString()
                                      : (reportData.endSelectedTime
                                                  .add(const Duration(days: 1))
                                                  .difference(reportData
                                                      .startSelectedTime)
                                                  .inMilliseconds /
                                              60000)
                                          .toStringAsFixed(2)
                                          .toString(),
                              start: reportData.startSelectedTime.toString(),
                              end: handleData.notCheckEnd == true
                                  ? reportData.startSelectedTime.toString()
                                  : reportData.endSelectedTime.toString(),
                              item: reportData.itemSelectedValue,
                              detail: detailController.text,
                              machineData: dropdownData.selectedMachine,
                              handleData: dropdownData.selectedHandle,
                              cellAndModel:
                                  partDataProvider.processSelectedValue,
                            );
                            // 送信後に項目を取得する関数
                            await handleNotifier.getMalData(
                                section: sectionData,
                                part: partData,
                                date:
                                    '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
                                shift: reportData.shiftSelectedValue,
                                amPm: reportData.amOrPmSelectedValue);
                          }
                        },
                        widthRate: 0.08,
                        color: Colors.blue,
                        text: '送信'),
                  ],
                ),

                BaseButton(
                    onPressed: () async {
                      if (reportData.humanController.text.isEmpty &&
                          reportData.humanHelperController.text.isEmpty) {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              title: const Text('エラー'),
                              content: const Text('全てのフィールドを入力してください'),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                  },
                                  child: const Text('OK'),
                                ),
                              ],
                            );
                          },
                        );
                      } else {
                        final reportNotifier =
                            ref.read(reportProvider.notifier);
                        await reportNotifier.sendData(
                          context: context,
                          section: sectionData,
                          part: partData,
                          date:
                              '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
                          dateYear: reportData.selectedDate.year,
                          dateMonth: reportData.selectedDate.month,
                          dateDay: reportData.selectedDate.day,
                          amPm: reportData.amOrPmSelectedValue,
                          shift: reportData.shiftSelectedValue,
                          name: reportData.humanController.text,
                          name2: reportData.humanHelperController.text,
                        );
                        await reportNotifier.sendFactoryTime(
                            section: sectionData,
                            part: partData,
                            date:
                                '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
                            shift: reportData.shiftSelectedValue,
                            amPm: reportData.amOrPmSelectedValue,
                            startTime: reportData.factoryStartTime,
                            endTime: reportData.factoryEndTime);
                      } // else fin
                    },
                    widthRate: 0.5,
                    color: Colors.red,
                    text: '作業終了'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

