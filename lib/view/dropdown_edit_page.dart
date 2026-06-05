import 'package:aggregate/component/base_button.dart';
import 'package:aggregate/component/base_icon_button.dart';
import 'package:aggregate/component/base_text_field.dart';
import 'package:aggregate/component/dropdown_list/machine_dropdown.dart';
import 'package:aggregate/notifiers/dropdown_notifier.dart';

import '../component/base_text.dart';
import '../component/dropdown_list/handle_dropdown.dart';
import '../importer.dart';
import '../notifiers/report_notifier.dart';

class DropdownEditPage extends ConsumerWidget {
  DropdownEditPage(this.sectionData, this.partList, {Key? key})
      : super(key: key);
  final String sectionData;
  final String partList;
  TextEditingController handleController = TextEditingController();
  TextEditingController machineController = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final double deviceHeight = MediaQuery.of(context).size.height;
    final double deviceWidth = MediaQuery.of(context).size.width;
    final dropdownData = ref.watch(dropdownProvider);
    final reportData = ref.watch(reportProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text('$partListと$sectionDataのドロップダウン項目編集画面'),
      ),
      body: Container(
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            BaseText(
              text: '$partListと$sectionDataの\nドロップダウン項目編集画面',
              size: 30,
            ),
            const SizedBox(
              height: 30,
            ),
            Container(
              height: deviceHeight * 0.12,
              width: deviceWidth * 0.85,
              decoration:
                  BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.black87)),
              child: Column(
                children: [
                  const SizedBox(height: 10,),
                  const BaseText(
                    text: '対応項目追加',
                    size: 30,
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
                            DropdownMenuItem(
                                value: '計画停止', child: Text('計画停止')),
                            DropdownMenuItem(
                                value: '頻発停止', child: Text('頻発停止')),
                            DropdownMenuItem(
                                value: '刃具交換', child: Text('刃具交換')),
                            DropdownMenuItem(
                                value: '品質対応', child: Text('品質対応')),
                            DropdownMenuItem(
                                value: '自主点検・修理', child: Text('自主点検・修理')),
                            DropdownMenuItem(
                                value: '保全修理', child: Text('保全修理')),
                            DropdownMenuItem(value: '待ち', child: Text('待ち')),
                            DropdownMenuItem(value: 'その他', child: Text('その他')),
                          ],
                          onChanged: (String? value) async {
                            final dropNotifier = ref.read(dropdownProvider.notifier);
                            final reportNotifier =
                                ref.read(reportProvider.notifier);
                            await reportNotifier.stateChange(value: value!);
                            await dropNotifier.getHandleData(
                                section: sectionData,
                                part: partList,
                                value: value);
                          }),
                      const SizedBox(
                        width: 20,
                      ),
                      BaseTextField(
                        keybordType: TextInputType.text,
                        controller: handleController,
                        color: Colors.white,
                        borderColor: Colors.black45,
                        hintText: '対応項目を追加',
                        widthRate: 0.2,
                      ),
                      const SizedBox(
                        width: 20,
                      ),
                      BaseButton(
                        onPressed: () async {
                          final dropNotifier =
                              ref.read(dropdownProvider.notifier);
                          if (handleController.text.isEmpty) {
                            ScaffoldMessenger.of(context)
                                .showSnackBar(const SnackBar(
                              content: Text('テキストを入力してください'),
                              backgroundColor: Colors.red,
                            ));
                          } else {
                            await dropNotifier.sendHandleData(
                              context: context,
                              section: sectionData,
                              part: partList,
                              value: reportData.itemSelectedValue,
                              handleData: handleController.text,
                            );
                            await dropNotifier.getHandleData(
                                section: sectionData,
                                part: partList,
                                value: reportData.itemSelectedValue);
                            handleController.clear();
                          }
                        },
                        widthRate: 0.3,
                        color: Colors.green,
                        text: '送信',
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20,),
            Container(
              height: deviceHeight * 0.1,
              width: deviceWidth * 0.85,
              decoration:
              BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.black87)),
              child: Column(
                children: [
                  const BaseText(
                    text: '設備名追加',
                    size: 30,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      BaseTextField(
                        keybordType: TextInputType.text,
                        controller: machineController,
                        color: Colors.white,
                        borderColor: Colors.black45,
                        hintText: '設備名を追加',
                        widthRate: 0.2,
                      ),
                      const SizedBox(
                        width: 20,
                      ),
                      BaseButton(
                        onPressed: () async {
                          final dropdownNotifier =
                              ref.read(dropdownProvider.notifier);
                          if (machineController.text.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                              content: Text('テキストを入力してください'),
                              backgroundColor: Colors.red,
                            ));
                          } else {
                            await dropdownNotifier.sendMachineData(
                              context: context,
                              section: sectionData,
                              part: partList,
                              machineData: machineController.text,
                            );
                            final dropNotifier = ref.read(dropdownProvider.notifier);
                            await dropNotifier.getMachineData(section: sectionData, part: partList);
                            machineController.clear();
                          }
                        },
                        widthRate: 0.3,
                        color: Colors.green,
                        text: '送信',
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20,),
            Container(
              height: deviceHeight * 0.1,
              width: deviceWidth * 0.85,
              decoration:
              BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.black87)),
              child: Column(
                children: [
                  const BaseText(text: '対応項目削除', size: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      HandleDropdown(
                          dropdownData: dropdownData,
                          sectionData: sectionData,
                          partList: partList),
                      const SizedBox(
                        width: 20,
                      ),
                      BaseIconButton(
                          onPressed: () async {
                            final dropNotifier = ref.read(dropdownProvider.notifier);
                            await dropNotifier.deleteHandleData(
                              section: sectionData,
                              part: partList,
                              context: context,
                              handle: dropdownData.selectedHandle,
                            );
                            await dropNotifier.getHandleData(
                                section: sectionData,
                                part: partList,
                                value: reportData.itemSelectedValue);
                            await dropNotifier.setSelectedHandle('未選択');
                          },
                          heightRate: 0.035,
                          widthRate: 0.2,
                          color: Colors.redAccent,
                          text: '削除',
                          icon: const Icon(Icons.delete))
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Container(
              height: deviceHeight * 0.1,
              width: deviceWidth * 0.85,
              decoration:
              BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.black87)),
              child: Column(
                children: [
                  const BaseText(text: '設備項目削除', size: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      MachineDropdown(
                          dropdownData: dropdownData,
                          sectionData: sectionData,
                          partList: partList),
                      const SizedBox(
                        width: 20,
                      ),
                      BaseIconButton(
                          onPressed: () async {
                            final dropNotifier = ref.read(dropdownProvider.notifier);
                            await dropNotifier.deleteMachineData(
                              section: sectionData,
                              part: partList,
                              context: context,
                              machine: dropdownData.selectedMachine,
                            );
                            await dropNotifier.getMachineData(section: sectionData, part: partList);
                            await dropNotifier.setSelectedMachine('未選択');
                          },
                          heightRate: 0.035,
                          widthRate: 0.2,
                          color: Colors.redAccent,
                          text: '削除',
                          icon: const Icon(Icons.delete))
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
