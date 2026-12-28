ENTRY { title } {} {}

FUNCTION {misc}
{ cite$ ": " * title width$ int.to.str$ * write$
  newline$
}

READ

ITERATE {call.type$}
