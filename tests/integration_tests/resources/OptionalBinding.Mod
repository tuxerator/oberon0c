MODULE OptionalBinding;

TYPE OPTION = ENUM
  Some: INTEGER;
  None
END;

VAR opt: OPTION;
  i: INTEGER;

BEGIN
  opt := OPTION.Some 4;

  IF OPTION.Some x = opt THEN i := x END
END OptionalBinding.
