MODULE Optional;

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
    opt := OPTION.Some i
  ELSE
    opt := OPTION.None
  END
END positive;
BEGIN
  positive(3, opt);
  IF OPTION.Some x = opt THEN
    a := x
  ELSE
    a := 0
  END;

  positive(-3, opt);
  IF OPTION.Some x = opt THEN
    b := x
  ELSE
    b := 0
  END;

  opt := OPTION.Some 10;
  WHILE OPTION.Some x = opt DO
    positive(x - 1, opt)
  END
END Optional.
