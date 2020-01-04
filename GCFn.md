# GCFn: функция С++

```Smalltalk
GCC subclass: #GCFn
	instanceVariableNames: ''
	classVariableNames: ''
	package: 'Graph'
```

### генерация кода

```Smalltalk
code generation
GCFn >> cc
	^ ( self at: #ret ) cc , ' ' , self val , '(){}' , String cr
```

