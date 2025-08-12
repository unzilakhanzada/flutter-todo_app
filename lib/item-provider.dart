import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'task.dart';

final itemListProvider =StateNotifierProvider<ItemProvider,List<Task>>((ref){
  return ItemProvider();
});
class ItemProvider extends StateNotifier<List<Task>> {
  ItemProvider() : super([]);

  void addItem(String title) {
    state = [...state, Task(title: title)];
  }
  void toogleItem(int index){
    state=[
      for(int i=0;i<state.length; i++)
        if (i == index) state[i].toggle() else state[i]
    ];
  }
  void removeItem(int index) {
    state = List.from(state)..removeAt(index);
  }

}