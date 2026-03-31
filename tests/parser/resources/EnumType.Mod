MODULE EnumType;

TYPE REC = RECORD
    x: BOOLEAN;
    y: INTEGER
  END;
  OPTION = ENUM
    Some: REC;
    None
  END;
  RECURS = ENUM
    Var: OPTION
  END;


VAR opt: OPTION;
  a: REC;
  r: REC;

BEGIN
  opt := OPTION.Some r;
  opt := OPTION.None

END EnumType.
