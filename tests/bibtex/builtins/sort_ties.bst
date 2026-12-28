ENTRY { title year } {} {}

FUNCTION {misc}
{ cite$ write$
  newline$
}

FUNCTION {by.title} { title 'sort.key$ := }

FUNCTION {by.year} { year 'sort.key$ := }

READ

ITERATE {by.title}

SORT

ITERATE {by.year}

SORT

ITERATE {call.type$}
