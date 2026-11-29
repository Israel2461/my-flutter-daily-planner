// Objects are instances of classes we are building our program around
class Task{

    // properties
    String todo;
    DateTime timeStamp;
    DateTime? due;
    bool done;


    // constructor(initializing our properties)
    Task({
        required this.todo,
        required this.timeStamp,
        this.due,
        required this.done
    });

    // Map funciton(converts whatever we are storing into Maps)
    Map toMap(){

        return{
            'todo': todo,
            'timeStamp': timeStamp,
            'due': due,
            'done': done       
            };
    }

    //task['done']
    factory Task.fromMap(Map task){
        return Task(
            todo: task['todo'], timeStamp: task['timeStamp'], due: task['due'], done: task['done']
            );
    }
}