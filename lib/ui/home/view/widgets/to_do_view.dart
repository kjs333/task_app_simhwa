import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:tap_debouncer/tap_debouncer.dart';
import 'package:task_app_simhwa/core/theme/app_theme.dart';
import 'package:task_app_simhwa/domain/model/to_do_model.dart';
import 'package:task_app_simhwa/ui/home/view_model/home_page_view_model.dart';

class ToDoView extends HookConsumerWidget {
  final ToDoModel todo;
  const ToDoView({super.key, required this.todo});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    //final isDone = useState(todo.isDone);
    return Container(
      height: 50,
      width: double.infinity,
      margin: EdgeInsets.symmetric(vertical: 8),
      padding: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: vrc(context).generalBack,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          TapDebouncer(
            cooldown: const Duration(milliseconds: 300),
            onTap: () async {
              await ref
                  .read(homePageViewModelProvider.notifier)
                  .toggleDone(id: todo.id, isDone: !todo.isDone);
            },
            builder: (context, onTap) {
              return GestureDetector(
                onTap: onTap,
                child: SizedBox(
                  width: 40,
                  child: todo.isDone
                      ? Icon(Icons.check_circle)
                      : Icon(Icons.circle_outlined),
                ),
              );
            },
          ),
          Expanded(
            child: TapDebouncer(
              cooldown: const Duration(seconds: 1),
              onTap: () async {
                context.go('/${todo.id}');
              },
              builder: (context, onTap) {
                return GestureDetector(
                  onTap: onTap,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: Hero(
                      tag: todo.id,
                      child: Material(
                        type: MaterialType.transparency,
                        child: Text(
                          todo.title,
                          style: todo.isDone
                              ? TextStyle(
                                  decoration: TextDecoration.lineThrough,
                                )
                              : null,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          TapDebouncer(
            cooldown: const Duration(milliseconds: 300),
            onTap: () async {
              await ref
                  .read(homePageViewModelProvider.notifier)
                  .toggleFavorite(id: todo.id, isFavorite: !todo.isFavorite);
            },
            builder: (context, onTap) {
              return GestureDetector(
                onTap: onTap,
                child: SizedBox(
                  width: 40,
                  child: todo.isFavorite
                      ? Icon(Icons.star)
                      : Icon(Icons.star_border),
                ),
              );
            },
          ),
          TapDebouncer(
            cooldown: const Duration(milliseconds: 500),
            onTap: () async {
              final result = await showCupertinoDialog(
                context: context,
                builder: (context) {
                  return CupertinoAlertDialog(
                    title: Text("삭제 하시겠습니까?", textAlign: TextAlign.center),
                    actions: [
                      TextButton(
                        onPressed: () => context.pop(false),
                        child: Text("취소"),
                      ),
                      TextButton(
                        style: ButtonStyle(iconAlignment: IconAlignment.end),
                        onPressed: () => context.pop(true),
                        child: Text("삭제", style: TextStyle(color: Colors.red)),
                      ),
                    ],
                  );
                },
              );
              if (result) {
                await ref
                    .read(homePageViewModelProvider.notifier)
                    .deleteTodo(id: todo.id);
              }
            },
            builder: (context, onTap) {
              return InkWell(
                onTap: onTap,
                child: SizedBox(width: 40, child: Icon(Icons.delete)),
              );
            },
          ),
        ],
      ),
    );
  }
}
