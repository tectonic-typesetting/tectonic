% Start at name number -1. A nonpositive number selects no name tokens.
% Literal text outside the name-part groups still appears in the result.

ENTRY
  { author }
  {}
  {}

INTEGERS { numnames nameptr }

STRINGS { fmt }

FUNCTION {one.format}
{ 'fmt :=
  "  " nameptr int.to.str$ * " " * fmt * " -> [" *
  author nameptr fmt format.name$ * "]" * write$
  newline$
}

FUNCTION {misc}
{ author num.names$ 'numnames :=
  cite$ ": " * numnames int.to.str$ * " names" * write$
  newline$
  #-1 'nameptr :=
  { nameptr numnames #1 + < }
    { "{ff~}{vv~}{ll}{, jj}" one.format
      "{vv~}{ll}{, jj}{, f.}" one.format
      "{v{}}{l{}}" one.format
      nameptr #1 + 'nameptr :=
    }
  while$
}

READ

ITERATE {call.type$}
