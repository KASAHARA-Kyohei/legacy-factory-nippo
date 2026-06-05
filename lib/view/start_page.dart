import 'package:aggregate/notifiers/part_notifier.dart';
import 'package:aggregate/view/add_page.dart';
import '../importer.dart';
import 'listview/section_list_for_dropdown.dart';
import 'listview/section_list_for_report.dart';

class StartPage extends ConsumerWidget {
  const StartPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final double deviceHeight = MediaQuery.of(context).size.height;
    final double deviceWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: const Text('日報アプリ'),
      ),
      body: Container(
        alignment: Alignment.center,
        child: Padding(
          padding: const EdgeInsets.all(50),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // 左上　出来高入力ページ
                  Stack(
                      alignment: Alignment.bottomCenter, children: [
                    InkWell(
                      onTap: () async {
                        final partNotifier = ref.read(partProvider.notifier);
                        await partNotifier.getSectionData();
                        // ignore: use_build_context_synchronously
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    const SectionListForReport()));
                      },
                      child: Container(
                        decoration: BoxDecoration(
                            gradient: LinearGradient(
                                begin: FractionalOffset.topLeft,
                                end: FractionalOffset.bottomRight,
                                colors: [
                                  const Color(0xffe8a8a8).withOpacity(0.6),
                                  const Color(0xfffd2083).withOpacity(0.6),
                                ],
                                stops: const [
                                  0.0,
                                  1.0,
                                ]),
                            border: Border.all(color: Colors.black45),
                            borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(30))),
                        width: deviceWidth * 0.39,
                        height: deviceHeight * 0.29,
                      ),
                    ),
                    const Positioned(
                        bottom: 130,
                        child: IgnorePointer(
                          child: Icon(
                            Icons.tablet_android,
                            size: 150,
                          ),
                        )),
                    Positioned(
                        bottom: 18,
                        child: IgnorePointer(
                          child: Text(
                            '運転記録入力画面',
                            style: GoogleFonts.pottaOne(
                                textStyle: const TextStyle(fontSize: 30)),
                          ),
                        ))
                  ]),
                  const SizedBox(
                    width: 21,
                  ),
                  // 右上　ドロップダウン編集ページ
                  Stack(
                      alignment: Alignment.bottomCenter, children: [
                    InkWell(
                      onTap: () async {
                        final partNotifier = ref.read(partProvider.notifier);
                        await partNotifier.getSectionData();
                        // ignore: use_build_context_synchronously
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                const SectionListForDropdown()));
                      },
                      child: Container(
                        decoration: BoxDecoration(
                            gradient: LinearGradient(
                                begin: FractionalOffset.topRight,
                                end: FractionalOffset.bottomLeft,
                                colors: [
                                  const Color(0xff9ec0e7).withOpacity(0.6),
                                  const Color(0xff203dfd).withOpacity(0.6),
                                ],
                                stops: const [
                                  0.0,
                                  1.0,
                                ]),
                            border: Border.all(color: Colors.black45),
                            borderRadius: const BorderRadius.only(
                                topRight: Radius.circular(30))),
                        width: deviceWidth * 0.39,
                        height: deviceHeight * 0.29,
                      ),
                    ),
                    const Positioned(
                        bottom: 130,
                        child: IgnorePointer(
                          child: Icon(
                            Icons.arrow_drop_down_circle_outlined,
                            size: 150,
                          ),
                        )),
                    Positioned(
                        bottom: 18,
                        child: IgnorePointer(
                          child: Text(
                            '項目編集画面',
                            style: GoogleFonts.pottaOne(
                                textStyle: const TextStyle(fontSize: 30)),
                          ),
                        ))
                  ]),
                ],
              ),
              const SizedBox(
                height: 21,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // 左下　編集ページ
                  Stack(
                      alignment: Alignment.bottomCenter, children: [
                    InkWell(
                      onTap: () async {
                        final partNotifier = ref.read(partProvider.notifier);
                        await partNotifier.getSectionData();
                        // ignore: use_build_context_synchronously
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                AddPage()));
                      },
                      child: Container(
                        decoration: BoxDecoration(
                            gradient: LinearGradient(
                                begin: FractionalOffset.bottomLeft,
                                end: FractionalOffset.topRight,
                                colors: [
                                  const Color(0xffeee0aa).withOpacity(0.6),
                                  const Color(0xfffdc920).withOpacity(0.6),
                                ],
                                stops: const [
                                  0.0,
                                  1.0,
                                ]),
                            border: Border.all(color: Colors.black45),
                            borderRadius: const BorderRadius.only(
                                bottomLeft: Radius.circular(30))),
                        width: deviceWidth * 0.39,
                        height: deviceHeight * 0.29,
                      ),
                    ),
                    const Positioned(
                        bottom: 130,
                        child: IgnorePointer(
                          child: Icon(
                            Icons.edit,
                            size: 150,
                          ),
                        )),
                    Positioned(
                        bottom: 18,
                        child: IgnorePointer(
                          child: Text(
                            '項目追加画面',
                            style: GoogleFonts.pottaOne(
                                textStyle: const TextStyle(fontSize: 30)),
                          ),
                        ))
                  ]),
                  const SizedBox(
                    width: 21,
                  ),
                  Stack(
                      alignment: Alignment.bottomCenter, children: [
                    InkWell(
                      onTap: () async {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              title: const Text('メンテ中'),
                              content: const Text('現在メンテナンス中です。ご迷惑をおかけして申し訳ありません。'),
                              actions: <Widget>[
                                TextButton(
                                  child: const Text('閉じる'),
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                  },
                                ),
                              ],
                            );
                          },
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: FractionalOffset.bottomRight,
                            end: FractionalOffset.topLeft,
                            colors: [
                              const Color(0xffc9eeaa).withOpacity(0.6),
                              const Color(0xff50fd20).withOpacity(0.6),
                            ],
                            stops: const [
                              0.0,
                              1.0,
                            ],
                          ),
                          border: Border.all(color: Colors.black45),
                          borderRadius: const BorderRadius.only(
                            bottomRight: Radius.circular(30),
                          ),
                        ),
                        width: deviceWidth * 0.39,
                        height: deviceHeight * 0.29,
                      ),
                    ),

                    const Positioned(
                        bottom: 130,
                        child: IgnorePointer(
                          child: Icon(
                            Icons.grading,
                            size: 150,
                          ),
                        )),
                    Positioned(
                        bottom: 18,
                        child: IgnorePointer(
                          child: Text(
                            'データ閲覧画面',
                            style: GoogleFonts.pottaOne(
                                textStyle: const TextStyle(fontSize: 30)),
                          ),
                        ))
                  ]),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
