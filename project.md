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
selector = {"." ident | "[" expression "]" | } | "::" ident
```

Example of assigning a variant to an Enum-Type:

```pascal
VAR opt: OPTION;

BEGIN
  opt := OPTION::Some 4;
END
```

Syntax for accessing the value of an Enum-Variant:

New productions:
```
OptionalBinding = ident selector "IF" ident selector "ELSE" expression "END";
```

Changed productions:
```
factor = ident selector | number | "(" expression ")" | OptionalBinding | "~" factor
```

Example of accessing the value of an Enum-Variant:

```pascal
VAR opt: OPTION;
  a: INTEGER;

BEGIN
  a := opt IF OPTION::Some ELSE 4 END;

  IF a < opt IF OPTION::Some ELSE 0 END THEN ... END
END
```

## Augmented Semantics

### Assignment Rules

If the left hand side is an Enum-Type the right hand side has be a variant of said Enum-Type.

### Type Inference Rules

The type of OptionalBinding is comprised as follows:

```
x: T := a: T1 IF b:T2 ELSE c:T2 END
```

`T1` has to be an Enum-Type.
`T2` needs to be a variant of `T1`
The following has to hold:
```
T = T2 = T3
```

## Envisioned Code Shape

Taking the example from above:

```pascal
TYPE OPTION = ENUM
  Some: INTEGER,
  None
END;

VAR opt: OPTION;
  i: INTEGER;

BEGIN
  opt := OPTION::Some 4;

  i := opt IF OPTION::Some ELSE 0 END;
END
```

Would be transformed to:

```llvm
  %enum_type = type { i8, ptr }
  %ptr_0 = alloca i32
  store i32 4, ptr %ptr_0

  %ptr_1 = alloca %enum_type
  store %enum_type {0, %ptr_1}, ptr %ptr_1

  %ptr_2 = alloca i32

  %ptr_3 = getelementptr %enum_type, ptr %ptr_1, i64 0, i32 0
  %tmp = load i8, ptr %ptr_2
  %cond = icomp eq i8 %tmp, 0
  br i1 %cond, label %IfEqual, label %IfUnequal
IfEqual:
  %ptr_4 = getelementptr %enum_type, ptr %ptr_1, i64 0, i32 1
  %ptr_5 = load ptr, ptr %ptr_4
  %tmp1 = load i32, ptr %ptr_5
  store i32 %tmp, ptr %ptr_2
IfUnequal:
  store i32 0, ptr %ptr_2
```

## Examples and Tests:

### Valid Examples

```pascal
TYPE OPTION = ENUM
  Some: INTEGER,
  None
END;

VAR opt: OPTION;
  i: INTEGER;

BEGIN
  opt := OPTION::Some 4;

  i := opt IF OPTION::Some ELSE 0 END;
END
```

```pascal
TYPE OPTION = ENUM
  Some: INTEGER,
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
  a := opt IF OPTION::Some ELSE 0 END;

  positive(-3, opt);
  b := opt IF OPTION::Some ELSE 0 END;
END
```

### Invalid Example

```pascal
TYPE OPTION = ENUM
  Some: INTEGER,
  None
END;

VAR opt: OPTION;
  i: BOOLEAN;

BEGIN
  opt := OPTION::Some 4;

  (* Mismatched types*)
  i := opt IF OPTION::Some ELSE 0 END;
END
```

## Notes

- Pascal has Sum-Types -> Inspiration for syntax
- Maybe use "." instead of "::" as scoping operator
- Add a type test expression and combine it with the OptionalBinding
