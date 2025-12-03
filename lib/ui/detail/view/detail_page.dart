import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:tap_debouncer/tap_debouncer.dart';
import 'package:task_app_simhwa/core/theme/app_theme.dart';
import 'package:task_app_simhwa/domain/model/to_do_model.dart';
import 'package:task_app_simhwa/ui/detail/view_model/detail_page_view_model.dart';
import 'package:task_app_simhwa/ui/home/view_model/home_page_view_model.dart';

class ToDoDetailPage extends HookConsumerWidget {
  final String id;
  const ToDoDetailPage({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todo = ref.watch(detailPageViewModelProvider(id))!;

    final titleController = useTextEditingController(text: todo.title);
    final descController = useTextEditingController(text: todo.description);
    final isFavorite = useState(todo.isFavorite);
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          //뒤로가기
          leading: TapDebouncer(
            cooldown: const Duration(seconds: 1),
            onTap: () async {
              if (titleController.text.isNotEmpty) {
                ToDoModel updatedTodo = todo.copyWith(
                  title: titleController.text,
                  description: descController.text,
                  isFavorite: isFavorite.value,
                );
                await ref
                    .read(homePageViewModelProvider.notifier)
                    .updateTodo(updated: updatedTodo);
                if (context.mounted) {
                  context.pop();
                }
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    backgroundColor: Colors.deepPurple,
                    content: Text(
                      "할 일을 입력해주세요.",
                      style: TextStyle(color: Colors.grey[200]),
                    ),
                    duration: const Duration(seconds: 2),
                  ),
                );
              }
            },
            builder: (context, onTap) {
              return GestureDetector(
                onTap: onTap,
                child: Container(
                  width: 50,
                  height: 50,
                  color: Colors.transparent,
                  child: Icon(Icons.arrow_back),
                ),
              );
            },
          ),
          actions: [
            TapDebouncer(
              cooldown: const Duration(milliseconds: 300),
              onTap: () async {
                isFavorite.value = !isFavorite.value;
              },
              builder: (context, onTap) {
                return GestureDetector(
                  onTap: onTap,
                  child: isFavorite.value
                      ? Icon(
                          Icons.star,
                          size: 24,
                          color: vrc(context).blackVSwhite,
                        )
                      : Icon(
                          Icons.star_border,
                          color: vrc(context).blackVSwhite,
                        ),
                );
              },
            ),
            SizedBox(width: 18),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            children: [
              //타이틀
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10),
                width: double.infinity,
                height: 50,
                child: Hero(
                  tag: todo.id,
                  child: Material(
                    type: MaterialType.transparency,
                    child: TextField(
                      style: TextStyle(
                        color: vrc(context).textColor300,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        decorationThickness: 0,
                      ),
                      maxLength: 20,
                      maxLines: 1,
                      controller: titleController,
                      decoration: InputDecoration(
                        fillColor: Colors.transparent,
                        counterText: "", // 글자수 카운트 없애기
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 30,
                child: Row(
                  children: [
                    SizedBox(width: 50, child: Icon(Icons.short_text_rounded)),
                    Expanded(child: Text("세부 내용은 다음과 같습니다.")),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    top: 10,
                    right: 25,
                    left: 25,
                    bottom: 25,
                  ),
                  child: TextField(
                    maxLines: null,
                    controller: descController,
                    decoration: InputDecoration(
                      fillColor: Colors.transparent,
                      counterText: "", // 글자수 카운트 없애기
                      hintText: "세부 내용은 여기에 작성합니다.",
                      border: InputBorder.none,
                    ),
                    style: TextStyle(decorationThickness: 0),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
