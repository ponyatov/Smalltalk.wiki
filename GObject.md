# GObject

![](object.png)

Инстансы этого класса и его наследников являются узлами [[объектного графа|объектный граф]]

```Smalltalk
Object subclass: #GObject
	instanceVariableNames: 'val slot nest'
	classVariableNames: ''
	package: 'Graph'
```
* `type` признак класса/типа узла, в Smalltalk реализуется через рефлексию: система всегда может получить описание класса для любого объекта
* `var` единичное (скалярное) значение -- имя объекта, значение числа/строки,..
* `slot` вложенные элементы: ссылки на другие узлы, адресуемые по имени <br>
при выполнении объектных графов может одновременно функционировать как ассоциативный массив, среда c определениями переменных (env, environment), словарь атрибутов объекта
* `nest` массив упорядоченных ссылок на узлы <br>
вектор, массив, стек, очередь

## Пример создания объектного графа

Выполнение этого кода с `print` 

```Smalltalk
( GObject initialize: #Hello )
// 
( GObject initialize: #World )
<<
( GObject initialize: #left )
>>
( GObject initialize: #right )
```

дает дамп построенного графа:
```
<object:Hello>
	object = <object:left>
	right = <object:right>
	0 : <object:World>
```

* имя класса переводится в нижний регистр, указывая что это инстанс этого объекта
* ведущая буква-префикс отрезается<br>(в Pharo не поддерживаются пространства имен, приходится использовать
префикс чтобы не перекрывать имена системных классов)

### инициализация

```Smalltalk
GObject class >> initialize: aVal
	^ ( self new ) initialize: aVal
```
```Smalltalk
GObject >> initialize: aVal
	val  := aVal.
	slot := Dictionary new.
	nest := OrderedCollection new.
```

### текстовый дамп

Дамп выводится в виде дерева, за начало берется интересующий нас узел, которому посылается одно из сообщений:

```Smalltalk
printing
GObject >> printString 
	^ self dump: 0 prefix: ''
```
```Smalltalk
printing
dump: depth prefix: pfx
	| tree idx |
	" header "
	tree := ( self pad: depth ) , ( self head: pfx ).
	" slot{}s "
	slot keysAndValuesDo: [ :key :item | tree := tree ,
		( item dump:(depth+1) prefix:(key , ' = ') ) ].
	" nest[]ed "
	idx := 0.
	nest do: [ :item | tree := tree ,
		( item dump:(depth+1) prefix:(idx asString , ' : ') ) .
		idx := idx+1. ].
	" subtree "
	^ tree
```

Выполняется рекурсивный обход графа, на каждом шаге рекурсии соответствующая секция дампа сдвигается
табуляциями. Сначала выводится заголовок в формате `<T:V>`, потом обходятся слоты, и вложенные элементы по порядку. Для слотов выводятся их имена, для вложенных элементов внутренний счетчик.

```Smalltalk
GObject >> head: prefix
	^ prefix , '<' , ( self type ) , ':' , ( self val ) , '>'
```
```Smalltalk
GObject >> type
	| type |
	type := self className asLowercase.
	^ type copyFrom: 2 to: ( type size)
```
```Smalltalk
GObject >> val
	^ val asString 
```
```Smalltalk
GObject >> pad: depth
	| tabs |
	tabs := String cr.
	depth timesRepeat: [ tabs := tabs , String tab ].
	^ tabs
```

### операторы

* `A // B` запихнуть `B` в `A.nest` как в стек
* `A << B` `(<T):B>` положить в слот по имени типа `A.slot[B.type]=B`
* `A >> B` `<T(:B>)` положить в слот по значению `A.slot[B.val]=B`

Если в методе нет явного возврата через `^`, возвращается `self`

```Smalltalk
operator
GObject >> #// that
	nest add: that.
```

```Smalltalk
operator
GObject >> #<< that
	self at: ( that type ) put: that.
```

```Smalltalk
operator
GObject >> #>> that
	self at: ( that val ) put: that.
```

### построение модели

`GObject` является базовым узлом самого общего вида, для построения моделей и представления знаний необходимо наследовать этот класс, чтобы [[pattern matching на графе]] мог выделять нужные участки для обработки по типам узлов.

### [[генерация C++ кода|генерация C кода]]
