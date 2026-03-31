# Oberon0 ENUM Type Extension

## Overview

The ENUM type introduced in this extension is a sum type implementation for Oberon0.
It has multiple different variants but only one of them can be instantiated.
The variants themselves can each hold a value of different types.
It closely resembles Haskell's sum types.

## Syntax

### Declaration

Syntax for defining an Enum-Type:

```
EnumType = "ENUM" VariantList "END"
VariantList = Variant {";" Variant}
Variant = identifier ":" type
```

Example of an Enum-Type declaration:

```pascal
TYPE MAYBEINT = ENUM
  Some: INTEGER;
  None
END;

VAR opt: MAYBEINT;
```

### Assignment

To assign a variant to a enum variable we state the desired variant before the assign-expression:

Syntax:
```
assignment = variable ":=" [enum-type "." variant] expression
```

```
```

Example of assigning a variant to an Enum-Type:

```pascal
opt := MAYBEINT.Some 4;
```

### Accessing Variant Values

Syntax for checking the contained Variant of an Enum-Variant and optionally binding it to a variable:

```
expression = enum-type "." variant [( [identifier] "=" variable]
```

Example of accessing the value of an Enum-Variant:

```pascal
IF MAYBEINT.Some x = opt THEN WriteInt(x) END;
```
`x` is a reference to the `INTEGER` contained in the `Some` Variant of `MAYBEINT` if `opt` is of the variant `Some`,

## Assignment Rules

If the left hand side is an Enum-Type the right hand side has to be a variant of said Enum-Type.

```pascal
TYPE MAYBEINT = ENUM
  Some: INTEGER;
  None
END;

VAR opt: MAYBEINT;

BEGIN
  opt := MAYBEINT.Some 4; (* Correct *)
  opt := 4; (* Error *)
```

# Video

A short demo video: [link](https://cloud.uni-konstanz.de/index.php/s/pkd2LRSr94oXiTk)
