% Give format.name$ format strings that BibTeX complains about, and one whose
% result can start with a tie.

ENTRY
  { author }
  {}
  {}

STRINGS { fmt }

FUNCTION {one.format}
{ 'fmt :=
  "  " fmt * " -> [" * author #1 fmt format.name$ * "]" * write$
  newline$
}

FUNCTION {misc}
{ cite$ write$
  newline$
  "{f~}{ll}" one.format
  "{f" one.format
  "{ll}{, f" one.format
  "{vv~}{ll}{j" one.format
  "{ff~}{x, }{ll}" one.format
  "{ll}{, xff}{, jj}" one.format
}

READ

ITERATE {call.type$}
