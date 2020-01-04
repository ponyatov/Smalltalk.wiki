# GObject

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

Выполнение этого кода с `print` дает дамп построенного графа:

```Smalltalk
( GObject initialize: #Hello )
// 
( GObject initialize: #World )
<<
( GObject initialize: #left )
>>
( GObject initialize: #right )
```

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
