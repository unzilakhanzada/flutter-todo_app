class Task{
  final String title;
  final bool isdone;
  Task({required this.title,this.isdone=false});
  Task toggle()=>Task(title: title, isdone: !isdone);
}