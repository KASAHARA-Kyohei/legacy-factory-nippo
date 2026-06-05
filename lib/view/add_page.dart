import 'package:aggregate/component/base_double_number_text_field.dart';
import 'package:aggregate/component/base_icon_button.dart';
import 'package:aggregate/component/base_text.dart';
import 'package:aggregate/component/base_utilization_text_field.dart';
import 'package:aggregate/notifiers/part_notifier.dart';
import '../component/base_text_field.dart';
import '../importer.dart';

class AddPage extends ConsumerWidget {
  AddPage({Key? key}) : super(key: key);
  TextEditingController sectionController = TextEditingController();
  TextEditingController partController = TextEditingController();
  TextEditingController firstColumnController = TextEditingController();
  TextEditingController secondColumnController = TextEditingController();
  TextEditingController thirdColumnController = TextEditingController();
  TextEditingController fourthColumnController = TextEditingController();
  TextEditingController fifthColumnController = TextEditingController();
  TextEditingController ctController = TextEditingController();
  TextEditingController utilizationController = TextEditingController();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final partNotifier = ref.read(partProvider.notifier);
    final deviceHeight = MediaQuery.of(context).size.height;
    final deviceWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text('ホーム画面'),
      ),
      body: Container(
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 部署登録
            SizedBox(
              height: deviceHeight * 0.1,
              width: deviceWidth * 0.5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const BaseText(text: '部署名記入', size: 30),
                  BaseTextField(
                    keybordType: TextInputType.text,
                    controller: sectionController,
                    color: Colors.white,
                    borderColor: Colors.black,
                    hintText: '部署名記入',
                    widthRate: 0.5,
                  ),
                ],
              ),
            ),
            SizedBox(
                height: deviceHeight * 0.1,
                width: deviceWidth * 0.5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const BaseText(text: 'ライン名記入', size: 30),
                    BaseTextField(
                      keybordType: TextInputType.text,
                      controller: partController,
                      color: Colors.white,
                      borderColor: Colors.black,
                      hintText: 'ライン名記入',
                      widthRate: 0.5,
                    ),
                  ],
                )),
            // 部品登録
            SizedBox(
              height: deviceHeight * 0.33,
              width: deviceWidth * 0.5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const BaseText(text: '部品登録フォーム', size: 30),
                  BaseTextField(
                    keybordType: TextInputType.text,
                    controller: firstColumnController,
                    color: Colors.white,
                    borderColor: Colors.black,
                    hintText: '1列目の部品と型式',
                    widthRate: 0.5,
                  ),
                  BaseTextField(
                    keybordType: TextInputType.text,
                    controller: secondColumnController,
                    color: Colors.white,
                    borderColor: Colors.black,
                    hintText: '2列目の部品と型式',
                    widthRate: 0.5,
                  ),
                  BaseTextField(
                    keybordType: TextInputType.text,
                    controller: thirdColumnController,
                    color: Colors.white,
                    borderColor: Colors.black,
                    hintText: '3列目の部品と型式',
                    widthRate: 0.5,
                  ),
                  BaseTextField(
                    keybordType: TextInputType.text,
                    controller: fourthColumnController,
                    color: Colors.white,
                    borderColor: Colors.black,
                    hintText: '4列目の部品と型式',
                    widthRate: 0.5,
                  ),
                  BaseTextField(
                    keybordType: TextInputType.text,
                    controller: fifthColumnController,
                    color: Colors.white,
                    borderColor: Colors.black,
                    hintText: '5列目の部品と型式',
                    widthRate: 0.5,
                  ),
                ],
              ),
            ),

            SizedBox(
              height: deviceHeight * 0.09,
              width: deviceWidth * 0.5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const BaseText(text: 'サイクルタイム', size: 30),
                  Row(
                    children: [
                      BaseDoubleNumberTextField(
                        keyboardType: TextInputType.number,
                        controller: ctController,
                        color: Colors.white,
                        borderColor: Colors.black,
                        widthRate: 0.1,
                        heightRate: 0.035,
                      ),
                      const SizedBox(width: 20,),
                      const BaseText(text: '分', size: 30),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: deviceHeight * 0.09,
              width: deviceWidth * 0.5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const BaseText(text: '目標可動率', size: 30),
                  Row(
                    children: [
                      UtilizationTextField(
                          keyboardType: TextInputType.number,
                          controller: utilizationController,
                          color: Colors.white,
                          borderColor: Colors.black,
                          widthRate: 0.1,
                          heightRate: 0.035),
                      const SizedBox(width: 20,),
                      const BaseText(text: '%', size: 30),
                    ],
                  ),
                ],
              ),
            ),
            // 総数データ登録
            BaseIconButton(
                onPressed: () async {
                  if (sectionController.text.isEmpty ||
                      partController.text.isEmpty ||
                      ctController.text.isEmpty ||
                      utilizationController.text.isEmpty) {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: const Text('エラー'),
                          content: const Text('部署、ショップ名、サイクル、目標可動率を入力してください'),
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
                  } else if (
                      // テキストフィールド重複チェック
                      firstColumnController.text ==
                              secondColumnController.text ||
                          firstColumnController.text ==
                              thirdColumnController.text ||
                          firstColumnController.text ==
                              fourthColumnController.text ||
                          firstColumnController.text ==
                              fifthColumnController.text ||
                          secondColumnController.text ==
                              thirdColumnController.text ||
                          secondColumnController.text ==
                              fourthColumnController.text ||
                          secondColumnController.text ==
                              fifthColumnController.text ||
                          thirdColumnController.text ==
                              fourthColumnController.text ||
                          thirdColumnController.text ==
                              fifthColumnController.text) {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: const Text('エラー'),
                          content: const Text('同じ値が複数のフィールドに入力されています'),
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
                    partNotifier.sendData(
                      context: context,
                      section: sectionController.text,
                      part: partController.text,
                      firstColumn: firstColumnController.text,
                      secondColumn: secondColumnController.text,
                      thirdColumn: thirdColumnController.text,
                      fourthColumn: fourthColumnController.text,
                      fifthColumn: fifthColumnController.text,
                      ct: ctController.text,
                      utilization: (double.parse(utilizationController.text) / 100).toString(),
                    );
                  }
                },
                heightRate: 0.035,
                widthRate: 0.5,
                color: Colors.green,
                text: '送信',
                icon: const Icon(Icons.send_rounded)),
          ],
        ),
      ),
    );
  }
}
