# Learn Smalltalk in Y minutes

Загрузка исходного кода: [smalltalk.st](https://learnxinyminutes.com/docs/files/smalltalk.st)

* Smalltalk is a fully object-oriented, dynamically typed, reflective programming language with no ‘non-object’ types.
* Smalltalk was created as the language to underpin the “new world” of computing exemplified by “human-computer symbiosis.”
* It was designed and created in part for educational use, more so for constructionist learning, at the Learning Research Group (LRG) of Xerox PARC by Alan Kay, Dan Ingalls, Adele Goldberg, Ted Kaehler, Scott Wallace, and others during the 1970s.

Feedback highly appreciated! Reach me at [@jigyasa_grover](https://twitter.com/jigyasa_grover) or send me an e-mail at grover.jigyasa1@gmail.com.

## The Basics
### Everything is an object

Yes, everything. Integers are instances of one of the numeric classes. Classes are instances of the class Metaclass and are just as manipulable as any other object. All classes are part of a single class tree; no disjoint class trees. Stack frames are objects and can be manipulated, which is how the debugger works. There are no pointers into memory locations that you can dereference and mess with.

### Functions are not called; messages are sent to objects

* Work is done by sending messages to objects, which decide how to respond to that message and run a method as a result, which eventually returns some object to the original message sending code.
* The system knows the class of the object receiving a message and looks up the message in that class’s list of methods. If it is not found, the lookup continues in the super class until either it is found or the root of the classes is reached and there is still no relevant method.
* If a suitable method is found the code is run, and the same process keeps on going with all the methods sent by that method and so on forever.
* If no suitable method is found an exception is raised, which typically results in a user interface notifier to tell the user that the message was not understood. It is entirely possible to catch the exception and do something to fix the problem, which might range from ‘ignore it’ to ‘load some new packages for this class and try again’.
* A method (more strictly an instance of the class CompiledMethod) is a chunk of Smalltalk code that has been compiled into bytecodes. Executing methods start at the beginning and return to the sender when a return is encountered (we use ^ to signify ‘return the follwing object’) or the end of the code is reached, in which case the current object running the code is returned.
