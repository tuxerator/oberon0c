# Oberon-0 Syntax & Semantics
The following sections describe the original syntax of Oberon-0 and the actual implementation in this compiler.

## Original Definitions Adapted
### Basic Vocabulary
#### Identifiers
`ident = letter {letter | digit}`
`letter = "A" | "B" | ... | "Z" | "a" | "b" | .. | "z"`
`digit = "0" | "1" | .. | "9"`

#### Numbers
`number = integer | real`
`integer = digit {digit} | digit {hexDigit} "H"
`hexDigit = digit | "A" | "B" | "C" | "D" | "E" | "F"`
`real = digit {digit} "." {digit} [ScaleFactor]`
`ScaleFactor = ("E" | "D") ["+" | "-"] digit {digit}`

#### Character Constants
`CharConstant = """ character """ | digit {hexDigit} "X"`
`character = digit | letter | " " | specialChar`

Where `specialChar` specialChar is any character that is not alphanumeric.

#### Strings
`string = """ {character} """

### Basic Types
The following is a list of builtin types.

#### Numeric Types
##### Integer Types
`SHORTINT, INTEGER, LONGINT`

##### Real Types
`REAL, LONGREAL`

##### Hierarchy of Numeric Types
$SHORTINT \sqsubseteq INTEGER \sqsubseteq LONGINT \sqsubseteq REAL \sqsubseteq LONGREAL$

The `MIN(T)` and `MAX(T)` functions return the minimal and maximal admissable value for any type `T`.

#### Boolean Type
`BOOLEAN`

#### Set Type
`SET` where a set definition is written:

`set = "{" [element {"," element}] "}"`
`element = expression [".." expression]`

#### Character Type
`CHAR`

### Declarations
#### Constant Declaration
`ConstDeclaration = ident ["*"] "=" ConstExpression`
`ConstExpression = expression`

#### Variable Declaration
`VarDeclaration = IdentList ":" type`
`IdentList = ident ["*"] {"," ident ["*"]}`
