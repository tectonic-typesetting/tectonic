% Print how format.name$ formats the names of an entry. The name numbers
% start at -1: BibTeX gives an empty string when the number isn't positive.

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
