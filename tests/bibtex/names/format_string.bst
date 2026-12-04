% Exercise literal text around an empty name, a leading tie, and malformed
% name-part groups in format.name$.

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
  "  index 0, [{ll}] -> [" write$
  author #0 "[{ll}]" format.name$ write$ "]" write$ newline$
  "{f~}{ll}" one.format
  "{f" one.format
  "{ll}{, f" one.format
  "{ll}{v" one.format
  "{vv}{l" one.format
  "{vv~}{ll}{j" one.format
  "{ff~}{x, }{ll}" one.format
  "{ll}{, xff}{, jj}" one.format
}

READ

ITERATE {call.type$}
