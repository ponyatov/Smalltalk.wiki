# Выучить Smalltalk за Y минут

оригинал: https://learnxinyminutes.com/docs/smalltalk/

Загрузка исходного кода: [smalltalk.st](https://learnxinyminutes.com/docs/files/smalltalk.st)

* Smalltalk - это полностью объектно-ориентированный (чистое ООП), динамически типизированный, рефлексивный язык программирования без «необъектных» типов.
* Smalltalk был создан как язык для поддержки «нового мира» компьютеров, примером которого является «симбиоз человека с компьютером».
* Он был разработан и создан частично для использования в образовательных целях, больше для [конструктивистского обучения](https://moodlearn.ru/mod/page/view.php?id=419), в группе исследований обучения (LRG, Learning Research Group) [Xerox PARC](https://www.parc.com/about-parc/parc-history) ([Алан Кей](https://ru.wikipedia.org/wiki/%D0%9A%D1%8D%D0%B9,_%D0%90%D0%BB%D0%B0%D0%BD_%D0%9A%D1%91%D1%80%D1%82%D0%B8%D1%81), [Дэн Ингаллс](https://en.wikipedia.org/wiki/Dan_Ingalls), [Адель Голдберг](https://en.wikipedia.org/wiki/Adele_Goldberg_(computer_scientist)), [Тед Келер](https://en.wikipedia.org/wiki/Ted_Kaehler), [Скотт Уоллес](https://wiki.squeak.org/squeak/387) и другие) в 1970-х годах.

Обратная связь высоко ценится! Связаться с автором англоязычного оригинала: [@jigyasa_grover](https://twitter.com/jigyasa_grover) или отправьте ему письмо на grover.jigyasa1@gmail.com.

проект по продвижению Smalltalk/Pharo: https://github.com/ponyatov/Smalltalk

## Основы

### Всё есть объект

Да, всё. Целые числа являются экземплярами одного из числовых классов. Классы являются экземплярами класса `Metaclass` и так же управляемы сообщениями, как и любой другой объект. Все классы являются частью одного дерева классов; нет непересекающихся деревьев классов. Кадры стека являются объектами и ими можно манипулировать, именно так и работает отладчик. Нет указателей на адреса в памяти, которые вы можете разыменовать и увязнуть в них.

### Функции не вызываются, их нет; объектам отправляются сообщения, которые активируют методы

* Работа выполняется путем отправки сообщений объектам, которые сами решают, как реагировать на это сообщение, и в результате запускают метод, который в конечном итоге возвращает некоторый объект коду отправителя сообщения.
* Система знает класс объекта, получающего сообщение, и ищет обработчик сообщения в списке методов этого класса. Если он не найден, поиск в продолжается цепочке суперклассов до тех пор, пока обработчик не будет найден, или пока не будет достигнут корень дерева классов, а соответствующий метод все еще не найден.
* Если подходящий метод найден, его код запускается, и тот же процесс передачи сообщений продолжается рекурсивно со всеми сообщениями, отправленными этим методом, и так далее до бесконечности.
* Если подходящего метода не найдено, возникает исключение, которое обычно приводит к уведомлению через пользовательский интерфейс отладчика, сообщающему пользователю, что сообщение не понято. Также возможно перехватить это исключение программно, и сделать что-то для решения проблемы, что может варьироваться от «игнорировать это» до «загрузить некоторые новые пакеты для этого класса и повторить попытку».
* Метод (если точнее, экземпляр класса `CompiledMethod`) -- это фрагмент кода на Smalltalk, который был скомпилирован в байт-код. Исполняемые методы запускаются с начала, и передают управление отправителю при обнаружении команды возврата (мы используем `^ object` для обозначения «вернуть этот объект»), или когда достигнут конец кода, в этом случае возвращается объект, который в текущий момент выполняет код (`self`, получатель текущего сообщения).

### Простой синтаксис

Smalltalk имеет очень простой синтаксис, полное описание которого полностью умещается на почтовой открытке.
Самая основная операция -- отправить сообщение объекту: `anObject aMessage`.

Есть три вида сообщений: 
* **унарное** единственное имя (`Symbol`), которое может состоять из нескольких слов, соединенных в то, что мы называем "верблюжьей записью", без аргументов. Например, '`size`', '`reverseBytes`', '`convertToLargerFormatPixels`'. Начинается со строчной буквы.
* **бинарное** небольшой набор символов, который часто используется для записи арифметических операторов в большинстве языков программирования, и требует единственного аргумента. Например ‘`+`’, ‘`//`’, ‘`@`’. _Smalltalk вообще не поддерживает традиционного приоритета операторов_, на это следует обратить особое внимание.
* **ключевые слова** наиболее общая форма записи сообщения, в которой можно передать несколько аргументов. Как и в случае унарной формы, мы используем camelcase для объединения слов, но в середине сообщения вставляются аргументы через двоеточие, которое используется для лексического разделения. Например, ‘`setTemperature:`’, ‘`at:put:`’, ‘`drawFrom:to:lineWidth:fillColor:`’

#### Пример

```result := myObject doSomethingWith: thatObject```

Мы отправляем сообщение ‘`doSomethingWith:`’ (`чтотоСделать:`) объекту `myObject` (`мойОбъект`). Это сообщение с одним аргументом, но это пока не важно. ‘`myObject`’ это экземпляр класса ‘`MyExampleClass`’ (`МойПримерКласса`) поэтому система смотрит на список сообщений, понимаемых классом `MyExampleClass`:
* `beClever`
* `doWierdThing:`
* `doSomethingWith`

В процессе поиска мы видим имя метода, который изначально выглядит как совпадение -- но нет, в его имени нет финального двоеточия. Поэтому мы продолжаем поиск в суперклассе: `MyExampleClass -super-> BigExampleClass`. Суперкласс `BigExampleClass` тоже имеет собственный список сообщений, которые он знает:
* `beClever`
* `doSomethingWith:`
* `buildCastleInAir`
* `annoyUserByDoing:`

Мы находим правильное точное соответствие и начинаем выполнять код найденного метода
```Smalltalk
doSomethingWith: argumentObject
    "Комментарий о том, для чего предназначен этот код,
     о любых известных ограничениях, проблемах,
     где еще он может быть документирован, и т.д."
    self size > 4
        ifTrue: [ ^ argumentObject sizeRelatingTo: self ].
```

Всё здесь, кроме префиксного оператора `^`, включает в себя отправку большего количества сообщений, повторяя процесс, описанный выше. Даже `ifTrue:`, которое, как вы думаете, является структурой управления в языке Smalltalk, является просто таким же сообщением, как и все остальные.

Мы начинаем с отправки `size` получателю `self`. `self` -- это объект, в данный момент выполняющий код, поэтому в данном случае это` myObject`, с которого мы начали. `size` -- очень распространенное сообщение, которое, как мы можем ожидать, говорит нам о том, насколько велик объект; вы можете очень просто найти его с помощью инструментов Smalltalk. Полученному результату мы посылаем сообщение `>` со старым добрым числом `4` (которое тоже является объектом; здесь нет странных примитивных типов, которые загрязняют семантику системы), и ни для кого не будет сюрпризом что `>` это сравнение, которое отвечает `true` или` false`. Этому логическому объекту (который на самом деле является объектом `Boolean` в Smalltalk) отправляется сообщение` ifTrue:` с блоком кода между `[ ... ]` в качестве аргумента; можно ожидать, что булево значение `true` будет запускать этот блок кода, а значение false -- его игнорировать.

Если блок запущен, мы делаем еще несколько посылок сообщений, отправляя их объекту-аргументу метода, и ни чем иным как `^` возвращаем ответ обратно в нашу начальную точку, и он присваивается переменной `result`. Если блок игнорируется, у нас, похоже, заканчивается код, поэтому возвращается и присваивается `self`.

## Краткая шпаргалка по Smalltalk

Взято из [Smalltalk шпаргалка](http://www.angelfire.com/tx4/cus/notes/smalltalk.html)

### Допустимые символы (в именах классов, сообщений, переменных,..):

* `a-z`
* `A-Z`
* `0-9`
* `.+/*~<>@%|&?`
* пробел, `tab`, `cr`, `lf`, `ff`

### Переменные:

* имена переменных должны быть объявлены перед использованием, но без объявления типа
* разделяемые переменные (глобальные переменные,  переменные класса) по соглашению обычно начинаются с большой буквы (за исключением зарезервированных имен, показанных ниже)
* локальные переменные (переменные экземпляра, временные внутри метода, аргументы метода и блока) обычно начинаются со строчных букв
* зарезервированные имена: `nil`,` true`, `false`,` self`, `super` и` thisContext`

### Области видимости переменных:

* Глобальная: определен в словаре с именем `Smalltalk` и доступен для всех объектов в системе
* Специальные: (зарезервированы) `Smalltalk`, `super`, `self`, `true`, `false` и `nil`
* Временные в методе: локальные для метода
* Временные в блоке: локальны для блока
* Пул: переменные в объекте словаря `Dictionary`, возможно совместно используемые с классами, не имеющими прямого отношения через наследование
* Параметры метода: автоматические временные переменные метода, которые называют входящие параметры. Присваивание недоступно.
* Параметры блока: автоматические переменные блока, которые называют входящие параметры. Присваивание недоступно.
* Класс: общие для всех экземпляров класса и его подклассов
* Экземпляр класса: уникальны для каждого экземпляра класса. Очень часто путают с переменными класса
* Переменные экземпляра: уникальны для каждого экземпляра класса

```Smalltalk
" Комментарии заключены в кавычки и могут быть произвольной длины и многострочными "
```
```Smalltalk
" Точка (.) является разделителем выражений. Не обязательна в последней строке метода "
```
#### окно Transcript:

```Smalltalk
Transcript clear.                        "очистка окна Transcript"
Transcript show: 'Hello World'.          "вывести строку"
Transcript nextPutAll: 'Hello World'.    "вывести строку"
Transcript nextPut: $A.                  "выести букву"
Transcript space.                        "вывести пробел"
Transcript tab.                          "вывести табуляцию"
Transcript cr.                           "вывод перевода строки"
'Hello' printOn: Transcript.             "добавить print string в окно"
'Hello' storeOn: Transcript.             "добавить store string в окно"
Transcript endEntry.                     "опустошить выходной буфер"
```

#### Присвоение значений переменным:

```Smalltalk
| x y |
x _ 4.                            "приваивание (Squeak) через левую стрелку <-"
x := 5.                           "присваивание"
x := y := z := 6.                 "каскадное присваивание"
x := (y := 6) + 1.
x := Object new.                  "привязка к новому экземпляру класса"
x := 123 class.                   "получить класс для объекта"
x := Integer superclass.          "получить суперкласс для класса"
x := Object allInstances.         "массив всех экземпляров класса"
x := Integer allSuperclasses.     "получить цепочку наследования для класса"
x := 1.2 hash.                    "получить hash для объекта"
y := x copy.                      "конструктор копирования"
y := x shallowCopy.               "копировать объект (не переопределяется)"
y := x deepCopy.                  "скопировать объект и переменные экземпляра"
y := x veryDeepCopy.              "полная копия дерева с использованием словаря"
```

#### Константы:

```Smalltalk
| b |
b := true.                "констранта true "
b := false.               "констранта false "
x := nil.                 "nil объект"
x := 1.                   "целочисленные константы (литералы)"
x := 3.14.                "константы с плавающей точкой"
x := 2e-2.                "дробные константы"
x := 16r0F.               "шестнадцатеричная константа".
x := -1.                  "отрицательные константы"
x := 'Hello'.             "строковая константа"
x := 'I''m here'.         "строка с escape одиночной кавычки"
x := $A.                  "символьная константа (буква)"
x := $ .                  "пробел"
x := #aSymbol.            "символ (имя)"
x := #(3 2 1).            "массив"
x := #('abc' 2 $a).       "массивы гетерогенные: можно смешивать типы"
```

#### Булевы операции:

```Smalltalk
| b x y |
x := 1. y := 2.
b := (x = y).                          "равны"
b := (x ~= y).                         "неравны"
b := (x == y).                         "идентичные"
b := (x ~~ y).                         "неидентичные"
b := (x > y).                          "больше"
b := (x < y).                          "меньше"
b := (x >= y).                         "больше или равно"
b := (x <= y).                         "меньше или равно"
b := b not.                            "булево НЕ"
b := (x < 5) & (y > 1).                "булево И"
b := (x < 5) | (y > 1).                "булево ИЛИ"
b := (x < 5) and: [y > 1].             "(short-circuit) И -- второй операнд выполняется по условию"
b := (x < 5) or: [y > 1].              "(short-circuit) ИЛИ"
b := (x < 5) eqv: (y > 1).             "test оба true или false"
b := (x < 5) xor: (y > 1).             "test если первый true или второй false"
b := 5 between: 3 and: 12.             "между (инклюзивно левый/правый)"
b := 123 isKindOf: Number.             "проверить, является ли объект классом или подклассом"
b := 123 isMemberOf: SmallInteger.     "проверить, является ли объект типом класса"
b := 123 respondsTo: sqrt.             "проверить, отвечает ли объект на сообщение"
b := x isNil.                          "is nil"
b := x isZero.                         "is ноль"
b := x positive.                       "положительный"
b := x strictlyPositive.               "больше нуля"
b := x negative.                       "отрацательный"
b := x even.                           "чётный"
b := x odd.                            "нечётный"
b := x isLiteral.                      "литеральная константа"
b := x isInteger.                      "целое"
b := x isFloat.                        "число с плавающей точкой"
b := x isNumber.                       "число"
b := $A isUppercase.                   "большая буква"
b := $A isLowercase.                   "строчная буква"
```

#### Арифметические выражения:

```Smalltalk
| x |
x := 6 + 3.                             "сложение"
x := 6 - 3.                             "вычитание"
x := 6 * 3.                             "умножение"
x := 1 + 2 * 3.                         "вычисление всегда без приоритетов: (1 + 2) * 3"
x := 5 / 3.                             "деление с дробным результатом"
x := 5.0 / 3.0.                         "деление в число с плавающей точкой"
x := 5.0 // 3.0.                        "целочисленное деление"
x := 5.0 \\ 3.0.                        "остаток от деления"
x := -5.                                "унарный минус"
x := 5 sign.                            "знак числа (1, -1 или 0)"
x := 5 negated.                         "-<получатель>"
x := 1.2 integerPart.                   "целая часть"
x := 1.2 fractionPart.                  "дробная часть"
x := 5 reciprocal.                      "обратная функция"
x := 6 * 3.1.                           "авто-приведение к float"
x := 5 squared.                         "функция квадрата"
x := 25 sqrt.                           "квадратный корень"
x := 5 raisedTo: 2.                     "степенная функция"
x := 5 raisedToInteger: 2.              "целочисленная степень"
x := 5 exp.                             "экспонента"
x := -5 abs.                            "модуль (абсолютное значение)"
x := 3.99 rounded.                      "округление"
x := 3.99 truncated.                    "усечение до целого"
x := 3.99 roundTo: 1.                   "округление до указанного знака"
x := 3.99 truncateTo: 1.                "усечение до указанного знака"
x := 3.99 floor.                        "округление вниз"
x := 3.99 ceiling.                      "округление вверх"
x := 5 factorial.                       "факториал"
x := -5 quo: 3.                         "целочисленное деление, округленное к нулю"
x := -5 rem: 3.                         "остаток от деления, округленный к нулю"
x := 28 gcd: 12.                        "наибольший общий знаменатель"
x := 28 lcm: 12.                        "наименьшее общее кратное"
x := 100 ln.                            "натуральный логарифм"
x := 100 log.                           "десятичный логарифм"
x := 100 log: 10.                       "floor of the log"
x := 180 degreesToRadians.              "градусы в радианы"
x := 3.14 radiansToDegrees.             "радианы в градусы"
x := 0.7 sin.                           "синус"
x := 0.7 cos.                           "косинус"
x := 0.7 tan.                           "тангенс"
x := 0.7 arcSin.                        "арксинус"
x := 0.7 arcCos.                        "акскосинус"
x := 0.7 arcTan.                        "арктангенс"
x := 10 max: 20.                        "максимум из 2х чисел"
x := 10 min: 20.                        "минимум из 2х чисел"
x := Float pi.                          "число pi"
x := Float e.                           "число е"
x := Float infinity.                    "бесконечность"
x := Float nan.                         "не-число"
x := Random new next; yourself. x next. "поток случайных чисел (от 0.0 до 1.0)"
x := 100 atRandom.                      "быстрое случайное число"
```

#### Побитовые операции:

```Smalltalk
| b x |
x := 16rFF bitAnd: 16r0F.           "побитовый И (наложение маски)"
x := 16rF0 bitOr: 16r0F.            "ИЛИ (установка бит)"
x := 16rFF bitXor: 16r0F.           "инверсия бит (в позиции 1 в маске)"
x := 16rFF bitInvert.               "инверсия всех бит"
x := 16r0F bitShift: 4.             "сдвиг влево"
x := 16rF0 bitShift: -4.            "сдвиг вправо"
"x := 16r80 bitAt: 7."              "чтение единичного бита из позиции (0|1) [!Squeak]"
x := 16r80 highbit.                 "позиция старшего установленного бита"
b := 16rFF allMask: 16r0F.          "проверить, все ли биты, указанные в маске, установлены"
b := 16rFF anyMask: 16r0F.          "проверить, установлен ли какой-либо бит по маске"
b := 16rFF noMask: 16r0F.           "проверить, все ли биты очищены по маске"
```

#### Преобразование:

```Smalltalk
| x |
x := 3.99 asInteger.               "в целое число (в Squeak усечение)"
x := 3.99 asFraction.              "в дробь"
x := 3 asFloat.                    "в плавающее число"
x := 65 asCharacter.               "целое в букву"
x := $A asciiValue.                "букву в целое"
x := 3.99 printString.             "объект в строку через printOn:"
x := 3.99 storeString.             "объект в строку через storeOn:"
x := 15 radix: 16.                 "в строку в указанном основании счисления"
x := 15 printStringBase: 16.       "в hex строку"
x := 15 storeStringBase: 16.
```

### Блоки:

* блоки являются объектами и могут быть присвоены переменной
* значением является последнее вычисленное выражение, если не было указано явно
* блоки могут быть вложенными
* определение `[ <аргументы> || <локальные переменные> | <выражения> ]`
* Squeak не поддерживает локальные переменные в блоках
* разрешено максимум три аргумента блока
* `^expression` завершает блок и метод (выходит из всех вложенных блоков)
* блоки, предназначенные для длительного хранения, не должны содержать `^`

```Smalltalk
| x y z |
x := [ y := 1. z := 2. ]. x value.                          "простое использование блока"
x := [ :argOne :argTwo |   argOne, ' and ' , argTwo.].      "блок с передачей аргументов"
Transcript show: (x value: 'First' value: 'Second'); cr.    "использовать блок с передачей аргументов"

"x := [ | z | z := 1.]. *** squeak не умеет переменные блока "
```

### Вызовы методов:

* унарные методы -- сообщения без аргументов
* бинарные методы
* keyword методы являются сообщения с селекторами разделенными двоеточием, включая стандартные категории/протоколы
* `initialize` `release` (методы, вызываемые для нового экземпляра из `new`)
* accessing: доступ (методы `get` / `set`)
* testing: тестирование (булевы тесты -- `is...`)
* comparing: сравнение (булевы тесты с параметром)
* displaying: отображение (графические методы GUI)
* printing: (методы для печати)
* updating: обновление (получение уведомлений об изменениях)
* private: (приватные методы для класса)
* instance-creation: (методы класса для создания экземпляра)

```Smalltalk
| x |
x := 2 sqrt.                                  "унарное сообщение"
x := 2 raisedTo: 10.                          "keyword сообщение"
x := 194 * 9.                                 "бинарное сообщение"
Transcript show: (194 * 9) printString; cr.   "комбинация (цепочка сообщений)"
x := 2 perform: #sqrt.                        "косвенный вызов метода"
Transcript                                    "каскадирование - отправка сообщений одному получателю"
   show: 'hello ';
   show: 'world';
   cr.
x := 3 + 2; * 100.                            "result=300. два сообщения одному получателю (3)"
```

### Условные выражения:

```Smalltalk
| x |
x > 10 ifTrue: [Transcript show: 'ifTrue'; cr].     "if then"
x > 10 ifFalse: [Transcript show: 'ifFalse'; cr].   "if else"

                                               "if then else"
x > 10                                                      
   ifTrue: [Transcript show: 'ifTrue'; cr]
   ifFalse: [Transcript show: 'ifFalse'; cr].

                                               "if else then"
x > 10                                                      
   ifFalse: [Transcript show: 'ifFalse'; cr]
   ifTrue: [Transcript show: 'ifTrue'; cr].
Transcript
   show:
      (x > 10
         ifTrue: ['ifTrue']
         ifFalse: ['ifFalse']);
   cr.

                                      "вложенные if then else"
Transcript                                                  
   show:
      (x > 10
         ifTrue: [x > 5
            ifTrue: ['A']
            ifFalse: ['B']]
         ifFalse: ['C']);
   cr.

                             "реализация switch через словарь"
switch := Dictionary new.     
switch at: $A put: [Transcript show: 'Case A'; cr].
switch at: $B put: [Transcript show: 'Case B'; cr].
switch at: $C put: [Transcript show: 'Case C'; cr].
result := (switch at: $B) value.
```

### Итерационные выражения (циклы):

```Smalltalk
| x y |
x := 4. y := 1.
[x > 0] whileTrue: [x := x - 1. y := y * 2].     "while true loop"
[x >= 4] whileFalse: [x := x + 1. y := y * 2].   "while false loop"
x timesRepeat: [y := y * 2].                     "times repeat loop (i := 1 to x)"
1 to: x do: [:a | y := y * 2].                   "for loop"
1 to: x by: 2 do: [:a | y := y / 2].             "for loop with specified increment"
#(5 4 3) do: [:a | x := x + a].                  "iterate over array elements"
```

### Стандартные типы

#### `Character`: буква

```Smalltalk
| x y |
x := $A.                         "character assignment"
y := x isLowercase.              "test if lower case"
y := x isUppercase.              "test if upper case"
y := x isLetter.                 "test if letter"
y := x isDigit.                  "test if digit"
y := x isAlphaNumeric.           "test if alphanumeric"
y := x isSeparator.              "test if separator char"
y := x isVowel.                  "test if vowel"
y := x digitValue.               "convert to numeric digit value"
y := x asLowercase.              "convert to lower case"
y := x asUppercase.              "convert to upper case"
y := x asciiValue.               "convert to numeric ascii value"
y := x asString.                 "convert to string"
b := $A <= $B.                   "comparison"
y := $A max: $B.
```

#### `Symbol`: символ

```Smalltalk
| b x y |
x := #Hello.                                      "symbol assignment"
y := 'String', 'Concatenation'.                   "symbol concatenation (result is string)"
b := x isEmpty.                                   "test if symbol is empty"
y := x size.                                      "string size"
y := x at: 2.                                     "char at location"
y := x copyFrom: 2 to: 4.                         "substring"
y := x indexOf: $e ifAbsent: [0].                 "first position of character within string"
x do: [:a | Transcript show: a printString; cr].  "iterate over the string"
b := x conform: [:a | (a >= $a) & (a <= $z)].     "test if all elements meet condition"
y := x select: [:a | a > $a].                     "return all elements that meet condition"
y := x asString.                                  "convert symbol to string"
y := x asText.                                    "convert symbol to text"
y := x asArray.                                   "convert symbol to array"
y := x asOrderedCollection.                       "convert symbol to ordered collection"
y := x asSortedCollection.                        "convert symbol to sorted collection"
y := x asBag.                                     "convert symbol to bag collection"
y := x asSet.                                     "convert symbol to set collection"
```

#### `String`: строка

```Smalltalk
| b x y |
x := 'This is a string'.                           "string assignment"
x := 'String', 'Concatenation'.                    "string concatenation"
b := x isEmpty.                                    "test if string is empty"
y := x size.                                       "string size"
y := x at: 2.                                      "char at location"
y := x copyFrom: 2 to: 4.                          "substring"
y := x indexOf: $a ifAbsent: [0].                  "first position of character within string"
x := String new: 4.                                "allocate string object"
x                                                  "set string elements"
   at: 1 put: $a;
   at: 2 put: $b;
   at: 3 put: $c;
   at: 4 put: $e.
x := String with: $a with: $b with: $c with: $d.  "set up to 4 elements at a time"
x do: [:a | Transcript show: a printString; cr].  "iterate over the string"
b := x conform: [:a | (a >= $a) & (a <= $z)].     "test if all elements meet condition"
y := x select: [:a | a > $a].                     "return all elements that meet condition"
y := x asSymbol.                                  "convert string to symbol"
y := x asArray.                                   "convert string to array"
x := 'ABCD' asByteArray.                          "convert string to byte array"
y := x asOrderedCollection.                       "convert string to ordered collection"
y := x asSortedCollection.                        "convert string to sorted collection"
y := x asBag.                                     "convert string to bag collection"
y := x asSet.                                     "convert string to set collection"
y := x shuffled.                                  "randomly shuffle string"
```

#### `Array`: массив постоянной длины

Fixed length collection - ByteArray: Array limited to byte elements (0-255) - WordArray: Array limited to word elements (0-2^32)

```Smalltalk
| b x y sum max |
x := #(4 3 2 1).                                 "constant array"
x := Array with: 5 with: 4 with: 3 with: 2.      "create array with up to 4 elements"
x := Array new: 4.                               "allocate an array with specified size"
x                                                "set array elements"
   at: 1 put: 5;
   at: 2 put: 4;
   at: 3 put: 3;
   at: 4 put: 2.
b := x isEmpty.                                  "test if array is empty"
y := x size.                                     "array size"
y := x at: 4.                                    "get array element at index"
b := x includes: 3.                              "test if element is in array"
y := x copyFrom: 2 to: 4.                        "subarray"
y := x indexOf: 3 ifAbsent: [0].                 "first position of element within array"
y := x occurrencesOf: 3.                         "number of times object in collection"
x do: [:a | Transcript show: a printString; cr]. "iterate over the array"
b := x conform: [:a | (a >= 1) & (a <= 4)].      "test if all elements meet condition"
y := x select: [:a | a > 2].                     "return collection of elements that pass test"
y := x reject: [:a | a < 2].                     "return collection of elements that fail test"
y := x collect: [:a | a + a].                    "transform each element for new collection"
y := x detect: [:a | a > 3] ifNone: [].          "find position of first element that passes test"
sum := 0. x do: [:a | sum := sum + a]. sum.      "sum array elements"
sum := 0. 1 to: (x size) 
            do: [:a | sum := sum + (x at: a)].   "sum array elements"
sum := x inject: 0 into: [:a :c | a + c].        "sum array elements"
max := x inject: 0 into: [:a :c | (a > c)        "find max element in array"
   ifTrue: [a]
   ifFalse: [c]].
y := x shuffled.                                 "randomly shuffle collection"
y := x asArray.                                  "convert to array"
"y := x asByteArray."                            "note: this instruction not available on Squeak"
y := x asWordArray.                              "convert to word array"
y := x asOrderedCollection.                      "convert to ordered collection"
y := x asSortedCollection.                       "convert to sorted collection"
y := x asBag.                                    "convert to bag collection"
y := x asSet.                                    "convert to set collection"
```

#### `OrderedCollection`: упорядоченный конктейнер

работает как массив изменяемой длины

```Smalltalk
| b x y sum max |
x := OrderedCollection 
     with: 4 with: 3 with: 2 with: 1.            "create collection with up to 4 elements"
x := OrderedCollection new.                      "allocate collection"
x add: 3; add: 2; add: 1; add: 4; yourself.      "add element to collection"
y := x addFirst: 5.                              "add element at beginning of collection"
y := x removeFirst.                              "remove first element in collection"
y := x addLast: 6.                               "add element at end of collection"
y := x removeLast.                               "remove last element in collection"
y := x addAll: #(7 8 9).                         "add multiple elements to collection"
y := x removeAll: #(7 8 9).                      "remove multiple elements from collection"
x at: 2 put: 3.                                  "set element at index"
y := x remove: 5 ifAbsent: [].                   "remove element from collection"
b := x isEmpty.                                  "test if empty"
y := x size.                                     "number of elements"
y := x at: 2.                                    "retrieve element at index"
y := x first.                                    "retrieve first element in collection"
y := x last.                                     "retrieve last element in collection"
b := x includes: 5.                              "test if element is in collection"
y := x copyFrom: 2 to: 3.                        "subcollection"
y := x indexOf: 3 ifAbsent: [0].                 "first position of element within collection"
y := x occurrencesOf: 3.                         "number of times object in collection"
x do: [:a | Transcript show: a printString; cr]. "iterate over the collection"
b := x conform: [:a | (a >= 1) & (a <= 4)].      "test if all elements meet condition"
y := x select: [:a | a > 2].                     "return collection of elements that pass test"
y := x reject: [:a | a < 2].                     "return collection of elements that fail test"
y := x collect: [:a | a + a].                    "transform each element for new collection"
y := x detect: [:a | a > 3] ifNone: [].          "find position of first element that passes test"
sum := 0. x do: [:a | sum := sum + a]. sum.      "sum elements"
sum := 0. 1 to: (x size) 
            do: [:a | sum := sum + (x at: a)].   "sum elements"
sum := x inject: 0 into: [:a :c | a + c].        "sum elements"
max := x inject: 0 into: [:a :c | (a > c)        "find max element in collection"
   ifTrue: [a]
   ifFalse: [c]].
y := x shuffled.                                 "randomly shuffle collection"
y := x asArray.                                  "convert to array"
y := x asOrderedCollection.                      "convert to ordered collection"
y := x asSortedCollection.                       "convert to sorted collection"
y := x asBag.                                    "convert to bag collection"
y := x asSet.                                    "convert to set collection"
```

#### `SortedCollection`: контейнер с сортировкой

like OrderedCollection except order of elements determined by sorting criteria

```Smalltalk
| b x y sum max |
x := SortedCollection 
     with: 4 with: 3 with: 2 with: 1.              "create collection with up to 4 elements"
x := SortedCollection new.                         "allocate collection"
x := SortedCollection sortBlock: [:a :c | a > c].  "set sort criteria"
x add: 3; add: 2; add: 1; add: 4; yourself.        "add element to collection"
y := x addFirst: 5.                                "add element at beginning of collection"
y := x removeFirst.                                "remove first element in collection"
y := x addLast: 6.                                 "add element at end of collection"
y := x removeLast.                                 "remove last element in collection"
y := x addAll: #(7 8 9).                           "add multiple elements to collection"
y := x removeAll: #(7 8 9).                        "remove multiple elements from collection"
y := x remove: 5 ifAbsent: [].                     "remove element from collection"
b := x isEmpty.                                    "test if empty"
y := x size.                                       "number of elements"
y := x at: 2.                                      "retrieve element at index"
y := x first.                                      "retrieve first element in collection"
y := x last.                                       "retrieve last element in collection"
b := x includes: 4.                                "test if element is in collection"
y := x copyFrom: 2 to: 3.                          "subcollection"
y := x indexOf: 3 ifAbsent: [0].                   "first position of element within collection"
y := x occurrencesOf: 3.                           "number of times object in collection"
x do: [:a | Transcript show: a printString; cr].   "iterate over the collection"
b := x conform: [:a | (a >= 1) & (a <= 4)].        "test if all elements meet condition"
y := x select: [:a | a > 2].                       "return collection of elements that pass test"
y := x reject: [:a | a < 2].                       "return collection of elements that fail test"
y := x collect: [:a | a + a].                      "transform each element for new collection"
y := x detect: [:a | a > 3] ifNone: [].            "find position of first element that passes test"
sum := 0. x do: [:a | sum := sum + a]. sum.        "sum elements"
sum := 0. 1 to: (x size) 
            do: [:a | sum := sum + (x at: a)].     "sum elements"
sum := x inject: 0 into: [:a :c | a + c].          "sum elements"
max := x inject: 0 into: [:a :c | (a > c)          "find max element in collection"
   ifTrue: [a]
   ifFalse: [c]].
y := x asArray.                                     "convert to array"
y := x asOrderedCollection.                         "convert to ordered collection"
y := x asSortedCollection.                          "convert to sorted collection"
y := x asBag.                                       "convert to bag collection"
y := x asSet.                                       "convert to set collection"
```

#### `Bag`: чумадан

как `OrderedCollection` но без фиксации порядка элементов

```Smalltalk
| b x y sum max |
x := Bag with: 4 with: 3 with: 2 with: 1.        "create collection with up to 4 elements"
x := Bag new.                                    "allocate collection"
x add: 4; add: 3; add: 1; add: 2; yourself.      "add element to collection"
x add: 3 withOccurrences: 2.                     "add multiple copies to collection"
y := x addAll: #(7 8 9).                         "add multiple elements to collection"
y := x removeAll: #(7 8 9).                      "remove multiple elements from collection"
y := x remove: 4 ifAbsent: [].                   "remove element from collection"
b := x isEmpty.                                  "test if empty"
y := x size.                                     "number of elements"
b := x includes: 3.                              "test if element is in collection"
y := x occurrencesOf: 3.                         "number of times object in collection"
x do: [:a | Transcript show: a printString; cr]. "iterate over the collection"
b := x conform: [:a | (a >= 1) & (a <= 4)].      "test if all elements meet condition"
y := x select: [:a | a > 2].                     "return collection of elements that pass test"
y := x reject: [:a | a < 2].                     "return collection of elements that fail test"
y := x collect: [:a | a + a].                    "transform each element for new collection"
y := x detect: [:a | a > 3] ifNone: [].          "find position of first element that passes test"
sum := 0. x do: [:a | sum := sum + a]. sum.      "sum elements"
sum := x inject: 0 into: [:a :c | a + c].        "sum elements"
max := x inject: 0 into: [:a :c | (a > c)        "find max element in collection"
   ifTrue: [a]
   ifFalse: [c]].
y := x asOrderedCollection.                       "convert to ordered collection"
y := x asSortedCollection.                        "convert to sorted collection"
y := x asBag.                                     "convert to bag collection"
y := x asSet.                                     "convert to set collection"
```

#### `Set`:

как `Bag` но все элементы уникальны (не дублируются)

#### `IdentitySet`:

uses identity test (== rather than =)

```Smalltalk
| b x y sum max |
x := Set with: 4 with: 3 with: 2 with: 1.        "create collection with up to 4 elements"
x := Set new.                                    "allocate collection"
x add: 4; add: 3; add: 1; add: 2; yourself.      "add element to collection"
y := x addAll: #(7 8 9).                         "add multiple elements to collection"
y := x removeAll: #(7 8 9).                      "remove multiple elements from collection"
y := x remove: 4 ifAbsent: [].                   "remove element from collection"
b := x isEmpty.                                  "test if empty"
y := x size.                                     "number of elements"
x includes: 4.                                   "test if element is in collection"
x do: [:a | Transcript show: a printString; cr]. "iterate over the collection"
b := x conform: [:a | (a >= 1) & (a <= 4)].      "test if all elements meet condition"
y := x select: [:a | a > 2].                     "return collection of elements that pass test"
y := x reject: [:a | a < 2].                     "return collection of elements that fail test"
y := x collect: [:a | a + a].                    "transform each element for new collection"
y := x detect: [:a | a > 3] ifNone: [].          "find position of first element that passes test"
sum := 0. x do: [:a | sum := sum + a]. sum.      "sum elements"
sum := x inject: 0 into: [:a :c | a + c].        "sum elements"
max := x inject: 0 into: [:a :c | (a > c)        "find max element in collection"
   ifTrue: [a]
   ifFalse: [c]].
y := x asArray.                                  "convert to array"
y := x asOrderedCollection.                      "convert to ordered collection"
y := x asSortedCollection.                       "convert to sorted collection"
y := x asBag.                                    "convert to bag collection"
y := x asSet.                                    "convert to set collection"
```

#### `Interval`: интервал значений

```Smalltalk
| b x y sum max |
x := Interval from: 5 to: 10.                     "create interval object"
x := 5 to: 10.
x := Interval from: 5 to: 10 by: 2.               "create interval object with specified increment"
x := 5 to: 10 by: 2.
b := x isEmpty.                                   "test if empty"
y := x size.                                      "number of elements"
x includes: 9.                                    "test if element is in collection"
x do: [:k | Transcript show: k printString; cr].  "iterate over interval"
b := x conform: [:a | (a >= 1) & (a <= 4)].       "test if all elements meet condition"
y := x select: [:a | a > 7].                      "return collection of elements that pass test"
y := x reject: [:a | a < 2].                      "return collection of elements that fail test"
y := x collect: [:a | a + a].                     "transform each element for new collection"
y := x detect: [:a | a > 3] ifNone: [].           "find position of first element that passes test"
sum := 0. x do: [:a | sum := sum + a]. sum.       "sum elements"
sum := 0. 1 to: (x size) 
            do: [:a | sum := sum + (x at: a)].    "sum elements"
sum := x inject: 0 into: [:a :c | a + c].         "sum elements"
max := x inject: 0 into: [:a :c | (a > c)         "find max element in collection"
   ifTrue: [a]
   ifFalse: [c]].
y := x asArray.                                   "convert to array"
y := x asOrderedCollection.                       "convert to ordered collection"
y := x asSortedCollection.                        "convert to sorted collection"
y := x asBag.                                     "convert to bag collection"
y := x asSet.                                     "convert to set collection"
```

#### `Associations`: единичная ассоциация

```Smalltalk
| x y |
x := #myVar->'hello'.
y := x key.
y := x value.
```

#### `Dictionary`: словарь

#### `IdentityDictionary`:

uses identity test (== rather than =)

```Smalltalk
| b x y |
x := Dictionary new.                   "allocate collection"
x add: #a->4; 
  add: #b->3; 
  add: #c->1; 
  add: #d->2; yourself.                "add element to collection"
x at: #e put: 3.                       "set element at index"
b := x isEmpty.                        "test if empty"
y := x size.                           "number of elements"
y := x at: #a ifAbsent: [].            "retrieve element at index"
y := x keyAtValue: 3 ifAbsent: [].     "retrieve key for given value with error block"
y := x removeKey: #e ifAbsent: [].     "remove element from collection"
b := x includes: 3.                    "test if element is in values collection"
b := x includesKey: #a.                "test if element is in keys collection"
y := x occurrencesOf: 3.               "number of times object in collection"
y := x keys.                           "set of keys"
y := x values.                         "bag of values"
x do: [:a | Transcript show: a printString; cr].            "iterate over the values collection"
x keysDo: [:a | Transcript show: a printString; cr].        "iterate over the keys collection"
x associationsDo: [:a | Transcript show: a printString; cr]."iterate over the associations"
x keysAndValuesDo: [:aKey :aValue | Transcript              "iterate over keys and values"
   show: aKey printString; space;
   show: aValue printString; cr].
b := x conform: [:a | (a >= 1) & (a <= 4)].      "test if all elements meet condition"
y := x select: [:a | a > 2].                     "return collection of elements that pass test"
y := x reject: [:a | a < 2].                     "return collection of elements that fail test"
y := x collect: [:a | a + a].                    "transform each element for new collection"
y := x detect: [:a | a > 3] ifNone: [].          "find position of first element that passes test"
sum := 0. x do: [:a | sum := sum + a]. sum.      "sum elements"
sum := x inject: 0 into: [:a :c | a + c].        "sum elements"
max := x inject: 0 into: [:a :c | (a > c)        "find max element in collection"
   ifTrue: [a]
   ifFalse: [c]].
y := x asArray.                                   "convert to array"
y := x asOrderedCollection.                       "convert to ordered collection"
y := x asSortedCollection.                        "convert to sorted collection"
y := x asBag.                                     "convert to bag collection"
y := x asSet.                                     "convert to set collection"

Smalltalk at: #CMRGlobal put: 'CMR entry'.        "put global in Smalltalk Dictionary"
x := Smalltalk at: #CMRGlobal.                    "read global from Smalltalk Dictionary"
Transcript show: (CMRGlobal printString).         "entries are directly accessible by name"
Smalltalk keys do: [ :k |                         "print out all classes"
   ((Smalltalk at: k) isKindOf: Class)
      ifFalse: [Transcript show: k printString; cr]].
Smalltalk at: #CMRDictionary put: (Dictionary new). "set up user defined dictionary"
CMRDictionary at: #MyVar1 put: 'hello1'.            "put entry in dictionary"
CMRDictionary add: #MyVar2->'hello2'.               "add entry to dictionary use key->value combo"
CMRDictionary size.                                 "dictionary size"
CMRDictionary keys do: [ :k |                       "print out keys in dictionary"
   Transcript show: k printString; cr].
CMRDictionary values do: [ :k |                     "print out values in dictionary"
   Transcript show: k printString; cr].
CMRDictionary keysAndValuesDo: [:aKey :aValue |     "print out keys and values"
   Transcript
      show: aKey printString;
      space;
      show: aValue printString;
      cr].
CMRDictionary associationsDo: [:aKeyValue |           "another iterator for printing key values"
   Transcript show: aKeyValue printString; cr].
Smalltalk removeKey: #CMRGlobal ifAbsent: [].         "remove entry from Smalltalk dictionary"
Smalltalk removeKey: #CMRDictionary ifAbsent: [].     "remove user dictionary from Smalltalk dictionary"
```

#### `Stream`: внутренний поток

```Smalltalk
| b x ios |
ios := ReadStream on: 'Hello read stream'.
ios := ReadStream on: 'Hello read stream' from: 1 to: 5.
[(x := ios nextLine) notNil] whileTrue: [Transcript show: x; cr].
ios position: 3.
ios position.
x := ios next.
x := ios peek.
x := ios contents.
b := ios atEnd.

ios := ReadWriteStream on: 'Hello read stream'.
ios := ReadWriteStream on: 'Hello read stream' from: 1 to: 5.
ios := ReadWriteStream with: 'Hello read stream'.
ios := ReadWriteStream with: 'Hello read stream' from: 1 to: 10.
ios position: 0.
[(x := ios nextLine) notNil] whileTrue: [Transcript show: x; cr].
ios position: 6.
ios position.
ios nextPutAll: 'Chris'.
x := ios next.
x := ios peek.
x := ios contents.
b := ios atEnd.
```

#### `FileStream`: поток в файловой системе

```Smalltalk
| b x ios |
ios := FileStream newFileNamed: 'ios.txt'.
ios nextPut: $H; cr.
ios nextPutAll: 'Hello File'; cr.
'Hello File' printOn: ios.
'Hello File' storeOn: ios.
ios close.

ios := FileStream oldFileNamed: 'ios.txt'.
[(x := ios nextLine) notNil] whileTrue: [Transcript show: x; cr].
ios position: 3.
x := ios position.
x := ios next.
x := ios peek.
b := ios atEnd.
ios close.
```

#### `Date`: дата

```Smalltalk
| x y |
x := Date today.                                "create date for today"
x := Date dateAndTimeNow.                       "create date from current time/date"
x := Date readFromString: '01/02/1999'.         "create date from formatted string"
x := Date newDay: 12 month: #July year: 1999    "create date from parts"
x := Date fromDays: 36000.                      "create date from elapsed days since 1/1/1901"
y := Date dayOfWeek: #Monday.                   "day of week as int (1-7)"
y := Date indexOfMonth: #January.               "month of year as int (1-12)"
y := Date daysInMonth: 2 forYear: 1996.         "day of month as int (1-31)"
y := Date daysInYear: 1996.                     "days in year (365|366)"
y := Date nameOfDay: 1                          "weekday name (#Monday,...)"
y := Date nameOfMonth: 1.                       "month name (#January,...)"
y := Date leapYear: 1996.                       "1 if leap year; 0 if not leap year"
y := x weekday.                                 "day of week (#Monday,...)"
y := x previous: #Monday.                       "date for previous day of week"
y := x dayOfMonth.                              "day of month (1-31)"
y := x day.                                     "day of year (1-366)"
y := x firstDayOfMonth.                         "day of year for first day of month"
y := x monthName.                               "month of year (#January,...)"
y := x monthIndex.                              "month of year (1-12)"
y := x daysInMonth.                             "days in month (1-31)"
y := x year.                                    "year (19xx)"
y := x daysInYear.                              "days in year (365|366)"
y := x daysLeftInYear.                          "days left in year (364|365)"
y := x asSeconds.                               "seconds elapsed since 1/1/1901"
y := x addDays: 10.                             "add days to date object"
y := x subtractDays: 10.                        "subtract days to date object"
y := x subtractDate: (Date today).              "subtract date (result in days)"
y := x printFormat: #(2 1 3 $/ 1 1).            "print formatted date"
b := (x <= Date today).                         "comparison"
```

#### `Time`: время

```Smalltalk
| x y |
x := Time now.                                      "create time from current time"
x := Time dateAndTimeNow.                           "create time from current time/date"
x := Time readFromString: '3:47:26 pm'.             "create time from formatted string"
x := Time fromSeconds: (60 * 60 * 4).               "create time from elapsed time from midnight"
y := Time millisecondClockValue.                    "milliseconds since midnight"
y := Time totalSeconds.                             "total seconds since 1/1/1901"
y := x seconds.                                     "seconds past minute (0-59)"
y := x minutes.                                     "minutes past hour (0-59)"
y := x hours.                                       "hours past midnight (0-23)"
y := x addTime: (Time now).                         "add time to time object"
y := x subtractTime: (Time now).                    "subtract time to time object"
y := x asSeconds.                                   "convert time to seconds"
x := Time millisecondsToRun: [                      "timing facility"
   1 to: 1000 do: [:index | y := 3.14 * index]].
b := (x <= Time now).                               "comparison"
```

#### `Point`: 2D точка

```Smalltalk
| x y |
x := 200@100.                            "obtain a new point"
y := x x.                                "x coordinate"
y := x y.                                "y coordinate"
x := 200@100 negated.                    "negates x and y"
x := (-200@-100) abs.                    "absolute value of x and y"
x := (200.5@100.5) rounded.              "round x and y"
x := (200.5@100.5) truncated.            "truncate x and y"
x := 200@100 + 100.                      "add scale to both x and y"
x := 200@100 - 100.                      "subtract scale from both x and y"
x := 200@100 * 2.                        "multiply x and y by scale"
x := 200@100 / 2.                        "divide x and y by scale"
x := 200@100 // 2.                       "divide x and y by scale"
x := 200@100 \\ 3.                       "remainder of x and y by scale"
x := 200@100 + 50@25.                    "add points"
x := 200@100 - 50@25.                    "subtract points"
x := 200@100 * 3@4.                      "multiply points"
x := 200@100 // 3@4.                     "divide points"
x := 200@100 max: 50@200.                "max x and y"
x := 200@100 min: 50@200.                "min x and y"
x := 20@5 dotProduct: 10@2.              "sum of product (x1*x2 + y1*y2)"
```

#### `Rectangle`: прямоугольник

```Smalltalk
Rectangle fromUser.
```

#### `Pen`: карандаш

```Smalltalk
| myPen |
Display restoreAfter: [
   Display fillWhite.

myPen := Pen new.                            "get graphic pen"
myPen squareNib: 1.
myPen color: (Color blue).                   "set pen color"
myPen home.                                  "position pen at center of display"
myPen up.                                    "makes nib unable to draw"
myPen down.                                  "enable the nib to draw"
myPen north.                                 "points direction towards top"
myPen turn: -180.                            "add specified degrees to direction"
myPen direction.                             "get current angle of pen"
myPen go: 50.                                "move pen specified number of pixels"
myPen location.                              "get the pen position"
myPen goto: 200@200.                         "move to specified point"
myPen place: 250@250.                        "move to specified point without drawing"
myPen print: 'Hello World' 
      withFont: (TextStyle default fontAt: 1).
Display extent.                              "get display width@height"
Display width.                               "get display width"
Display height.                              "get display height"

].
```

#### Динамический вызов методов / компиляция:

```Smalltalk
| receiver message result argument keyword1 keyword2 argument1 argument2 |

"unary message"
receiver := 5.
message := 'factorial' asSymbol.
result := receiver perform: message.
result := Compiler evaluate: ((receiver storeString), ' ', message).
result := (Message new setSelector: message arguments: #()) sentTo: receiver.

"binary message"
receiver := 1.
message := '+' asSymbol.
argument := 2.
result := receiver perform: message withArguments: (Array with: argument).
result := Compiler evaluate: ((receiver storeString), ' ', message, ' ', (argument storeString)).
result := (Message new setSelector: message arguments: (Array with: argument)) sentTo: receiver.

"keyword messages"
receiver := 12.
keyword1 := 'between:' asSymbol.
keyword2 := 'and:' asSymbol.
argument1 := 10.
argument2 := 20.

result := receiver
   perform: (keyword1, keyword2) asSymbol
   withArguments: (Array with: argument1 with: argument2).

result := Compiler evaluate:
   ((receiver storeString), ' ', keyword1, (argument1 storeString) , ' ', keyword2, (argument2 storeString)).

result := (Message
   new
      setSelector: (keyword1, keyword2) asSymbol
      arguments: (Array with: argument1 with: argument2))
   sentTo: receiver.
```

#### Класс / МетаКласс:

```Smalltalk
| b x |
x := String name.                     "class name"
x := String category.                 "organization category"
x := String comment.                  "class comment"
x := String kindOfSubclass.           "subclass type - subclass: variableSubclass, etc"
x := String definition.               "class definition"
x := String instVarNames.             "immediate instance variable names"
x := String allInstVarNames.          "accumulated instance variable names"
x := String classVarNames.            "immediate class variable names"
x := String allClassVarNames.         "accumulated class variable names"
x := String sharedPools.              "immediate dictionaries used as shared pools"
x := String allSharedPools.           "accumulated dictionaries used as shared pools"
x := String selectors.                "message selectors for class"
x := String sourceCodeAt: #size.      "source code for specified method"
x := String allInstances.             "collection of all instances of class"
x := String superclass.               "immediate superclass"
x := String allSuperclasses.          "accumulated superclasses"
x := String withAllSuperclasses.      "receiver class and accumulated superclasses"
x := String subclasses.               "immediate subclasses"
x := String allSubclasses.            "accumulated subclasses"
x := String withAllSubclasses.        "receiver class and accumulated subclasses"
b := String instSize.                 "number of named instance variables"
b := String isFixed.                  "true if no indexed instance variables"
b := String isVariable.               "true if has indexed instance variables"
b := String isPointers.               "true if index instance vars contain objects"
b := String isBits.                   "true if index instance vars contain bytes/words"
b := String isBytes.                  "true if index instance vars contain bytes"
b := String isWords.                  "true if index instance vars contain words"
Object withAllSubclasses size.        "get total number of class entries"
```

#### Отладка:

```Smalltalk
| a b x |
x yourself.                             "returns receiver"
String browse.                          "browse specified class"
x inspect.                              "open object inspector window"
x confirm: 'Is this correct?'.
x halt.                                 "breakpoint to open debugger window"
x halt: 'Halt message'.
x notify: 'Notify text'.
x error: 'Error string'.                "open up error window with title"
x doesNotUnderstand: #cmrMessage.       "flag message is not handled"
x shouldNotImplement.                   "flag message should not be implemented"
x subclassResponsibility.               "flag message as abstract"
x errorImproperStore.                   "flag an improper store into indexable object"
x errorNonIntegerIndex.                 "flag only integers should be used as index"
x errorSubscriptBounds.                 "flag subscript out of bounds"
x primitiveFailed.                      "system primitive failed"

a := 'A1'. b := 'B2'. a become: b.      "switch two objects"
Transcript show: a, b; cr.
```

### Прочее

```Smalltalk
| x |
"Smalltalk condenseChanges."                    "compress the change file"
x := FillInTheBlank request: 'Prompt Me'.       "prompt user for input"
Utilities openCommandKeyHelp
```

## Готовы к большему?

### Системы Smalltalk в online

Most Smalltalks are either free as in OSS or have a free downloadable version with some payment required for commercial usage. * Squeak * Pharo * Smalltalk/X * Gemstone * VA Smalltalk * VisualWorks Smalltalk

### Smalltalk книги и статьи

* [Smalltalk Programming Resources](http://www.whoishostingthis.com/resources/smalltalk/)
* [Smalltalk Cheatsheet](http://www.angelfire.com/tx4/cus/notes/smalltalk.html)
* [Smalltalk-72 Manual](http://www.bitsavers.org/pdf/xerox/parc/techReports/Smalltalk-72_Instruction_Manual_Mar76.pdf)
* [GNU Smalltalk User’s Guide](https://www.gnu.org/software/smalltalk/manual/html_node/Tutorial.html)

### Историческая документация

* [BYTE: A Special issue on Smalltalk](https://archive.org/details/byte-magazine-1981-08)
* [Smalltalk-72 Manual](http://www.bitsavers.org/pdf/xerox/parc/techReports/Smalltalk-72_Instruction_Manual_Mar76.pdf)
* [Smalltalk, Objects, and Design](https://books.google.co.in/books?id=W8_Une9cbbgC&printsec=frontcover&dq=smalltalk&hl=en&sa=X&ved=0CCIQ6AEwAWoVChMIw63Vo6CpyAIV0HGOCh3S2Alf#v=onepage&q=smalltalk&f=false)
* [Smalltalk: An Introduction to Application Development Using VisualWorks](https://books.google.co.in/books?id=zalQAAAAMAAJ&q=smalltalk&dq=smalltalk&hl=en&sa=X&ved=0CCgQ6AEwAmoVChMIw63Vo6CpyAIV0HGOCh3S2Alf/)

Есть предложение? Возможно исправление? Для оригинального Smalltalk in Y minutes [откройте Issue](https://github.com/adambard/learnxinyminutes-docs/issues/new) в репе Github, или сделайте [pull request](https://github.com/adambard/learnxinyminutes-docs/edit/master/smalltalk.html.markdown) из собственной репы!

Автор [англоязычного оригинала](https://learnxinyminutes.com/docs/smalltalk/) **Jigyasa Grover**, и обновляется [шестью контрибуторами](https://github.com/adambard/learnxinyminutes-docs/blame/master/smalltalk.html.markdown).

[Перевод](https://github.com/ponyatov/Smalltalk/wiki/Learn-Smalltalk-in-Y-minutes) и проект по продвижению Smalltalk/Pharo: https://github.com/ponyatov/Smalltalk
