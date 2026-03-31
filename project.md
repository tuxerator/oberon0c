# Milestone 6 - Language Extension for Oberon-0

Sum-Types or Enum-Types

## Description

A type which has multiple different variants but only can be instantiated with one of these variants.
The variants themself can each hold a value which can be different types.
The value of an variant can be accessed through a 

## Syntax

Syntax for defining an Enum-Type:

New productions:
```
EnumType = "ENUM" VariantList "END"
VariantList = Variant {";" Variant}
Variant = ident ":" type
```

Changed productions:
```
type = ident | ArrayType | RecordType | EnumType
```

Example of an Enum-Type definition:

```pascal
TYPE OPTION = ENUM
  Some: INTEGER;
  None
END;
```

Syntax for assigning variant to an Enum-Type:

Changed productions:
```
assignment = ident selector ":=" [ident selector] expression
```

Example of assigning a variant to an Enum-Type:

```pascal
VAR opt: OPTION;

BEGIN
  opt := OPTION.Some 4;
END
```


Syntax for checking the contained Variant of an Enum-Variant and optionally binding it to a variable:

Changed productions:
```
expression = SimpleExpression [( [ident] "=" | "#" | "<" | "<=" | ">" | ">=") SimpleExpression]
```

Example of accessing the value of an Enum-Variant:

```pascal
VAR opt: OPTION;
  a: INTEGER;

BEGIN
  
  IF OPTION.Some x = opt THEN a := x END;

  IF OPTION.Some x = opt THEN
    IF a < x THEN
      ...
    END
  END
END
```

## Augmented Semantics

### Assignment Rules

If the left hand side is an Enum-Type the right hand side has be a variant of said Enum-Type.

### Type Inference Rules

The type of OptionalBinding is comprised as follows:

```
a: T1 IS b:T2 c:T3
```

`T1` has to be an Enum-Type.
`T2` needs to be a variant of `T1`
`T3` is of type `T2`

## Envisioned Code Shape

Taking the example from above:

```pascal
TYPE OPTION = ENUM
  Some: INTEGER;
  None
END;

VAR opt: OPTION;
  i: INTEGER;

BEGIN
  opt := OPTION::Some 4;

  IF OPTION::Some x = opt THEN i := x END;
END
```

Would be transformed to:

```llvm
  %enum_type = type { i8, i32 }

  %opt = alloca %enum_type
  store i8 0, ptr %opt
  %ptr_1 = getelementptr %enum_type, ptr %opt, i64 0, i32 1
  store i32 4, ptr %ptr_1
  

  %i = alloca i32

  %ptr_3 = getelementptr %enum_type, ptr %opt, i64 0, i32 0
  %tmp = load i8, ptr %ptr_2
  %cond = icomp eq i8 %tmp, 0
  br i1 %cond, label %IfEqual, label %IfUnequal
IfEqual:
  %x = getelementptr %enum_type, ptr %opt, i64 0, i32 1
  %tmp = load i32, ptr %x
  store i32 %tmp, ptr %a
```

## Examples and Tests:

### Valid Examples

```pascal
TYPE OPTION = ENUM
  Some: INTEGER;
  None
END;

VAR opt: OPTION;
  i: INTEGER;

BEGIN
  opt := OPTION::Some 4;

  IF opt IS OPTION.Some x THEN i := x END;
END
```

```pascal
TYPE OPTION = ENUM
  Some: INTEGER;
  None
END;

VAR opt: OPTION;
  a: INTEGER;
  b: INTEGER;

PROCEDURE positive(i: INTEGER; VAR opt: OPTION);
BEGIN
  IF i >= 0 THEN
    opt := OPTION::Some i
  ELSE
    opt := OPTION::None
  END
BEGIN
  positive(3, opt);
  IF opt IS OPTION.Some x THEN
    a := x
  ELSE
    a := 0
  END;

  positive(-3, opt);
  IF opt IS OPTION.Some x THEN
    b := x
  ELSE
    b := 0
  END;

  opt := OPTION.Some 10;
  WHILE opt IS OPTION.Some x DO
    positive(x - 1, opt);
  END
END
```

### Invalid Example

```pascal
TYPE OPTION = ENUM
  Some: INTEGER;
  None
END;

VAR opt: OPTION;
  i: BOOLEAN;

BEGIN
  opt := OPTION::Some 4;

  IF opt IS OPTION::Some x THEN 
    (* Mismatched types*)
    i := x
  END;
END
```
