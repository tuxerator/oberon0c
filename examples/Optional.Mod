MODULE Optional;

TYPE MAYBEINT = ENUM
  Some: INTEGER;
  None
END;

VAR opt: MAYBEINT ;
  a: INTEGER;
  b: INTEGER;

PROCEDURE positive(i: INTEGER; VAR opt: MAYBEINT );
BEGIN
  IF i >= 0 THEN
    opt := MAYBEINT.Some i
  ELSE
    opt := MAYBEINT.None
  END
END positive;
BEGIN
  positive(3, opt);

  IF MAYBEINT.Some x = opt THEN
    x := -1
  END;
 
  IF MAYBEINT.Some x = opt THEN
    a := x
  ELSE
    a := 0
  END;

  positive(-3, opt);
  IF MAYBEINT.Some x = opt THEN
    b := x
  ELSE
    b := 0
  END;


  opt := MAYBEINT.Some 10;
  WHILE MAYBEINT.Some x = opt DO
    WriteInt(x);
    WriteLn();
    positive(x - 1, opt);
    WriteInt(x);
    WriteLn()
  END;

  WriteInt(a);
  WriteLn();
  WriteInt(b);
  WriteLn();

  IF MAYBEINT.Some x = opt THEN
    WriteInt(x)
  ELSE
    WriteInt(-10)
  END
END Optional.
