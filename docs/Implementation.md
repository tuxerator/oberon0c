# Implementation

A brief overview over the Implementation of the `ENUM` type.

## Parser

The parser was extended to accept the declaration of an `ENUM` type with the new productions.
In order to keep the changes minimal the grammar changes where kept to a minimum.
To realise the proposed syntax for the assingment and optional binding the following changes to the grammar were made:
```
expression = SimpleExpression [( [ident] "=" | "#" | "<" | "<=" | ">" | ">=") SimpleExpression]
assignment = ident selector ":=" [ident selector] expression
```

The IF-Statement and WHILE-Statement need to create a new scope to prevent the optional binding being accessible outside their bodies.

## Semantic Analyzer

The semantic analyzer was extended also type check `ENUM` assignments. 
In order to be able to generate a correct assignment it is necessary to save the variant to be assigned in the AssignmentNode.

For the optional binding a new AST-Node was introduced. It holds the variant to be checked as well a declaration node for the variable to be bound.

## Code Generator

To represent a `ENUM` in memory a struct type with 2 element gets allocated. 
The first element stores the variant as a `uint8` while the second stores the value of the variant.
For this to work the second element allocates the space needed to store the biggest of all variant types.

For an assignment the requested values simply are stored.

For the optional binding code is generated to check if the `ENUM` holds the requested variant
and a pointer to the second element of the representing struct is stored.
