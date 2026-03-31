MODULE EnumType;

TYPE REC = RECORD
    x: BOOLEAN;
    y: INTEGER
  END;
  OPTION = ENUM
    Some: REC;
    None
  END;


VAR opt: OPTION;
  a: REC;
  r: REC;

BEGIN
  opt := OPTION.Some r;
  opt := OPTION.None;

  IF OPTION.Some x = opt THEN a := x END
END EnumType.
