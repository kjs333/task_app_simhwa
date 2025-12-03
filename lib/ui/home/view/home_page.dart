import 'package:flutter/material.dart';
import 'package:tap_debouncer/tap_debouncer.dart';
import 'package:task_app_simhwa/core/theme/app_theme.dart';
import 'package:task_app_simhwa/domain/model/to_do_model.dart';
import 'package:task_app_simhwa/ui/home/view/widgets/home_page_body.dart';
import 'package:task_app_simhwa/ui/home/view/widgets/home_page_bottomsheet.dart';

class HomePage extends StatelessWidget {
  final String titleName;
  const HomePage({super.key, required this.titleName});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: vrc(context).bodyBack,
      appBar: AppBar(
        backgroundColor: vrc(context).appBarBack,
        title: Text(
          titleName,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        centerTitle: true,
      ),
      // 투두리스트 비어있으면 그림과 설명, 아니면 할 일 목록 위젯 넣기
      body: HomePageBody(titleName: titleName),
      // 투두 추가 버튼
      floatingActionButton: TapDebouncer(
        cooldown: Duration(milliseconds: 500),
        onTap: () async {
          await showModalBottomSheet<ToDoModel>(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            context: context,
            builder: (context) => HomePageBottomsheet(),
          );
        },
        builder: (context, onTap) {
          return FloatingActionButton(
            backgroundColor: fxc(context).brandColor,
            shape: CircleBorder(),
            onPressed: onTap,
            child: Icon(Icons.add, color: Colors.white, size: 24),
          );
        },
      ),
    );
  }
}
