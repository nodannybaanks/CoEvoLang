:- initialization(main).

main :-
    read_line_to_string(user_input, Line),
    ( sub_string(Line, _, _, _, '"op":"error"')
    -> format('{"ok":false,"engine":"prolog","error":"requested_error"}~n')
    ;  ( sub_string(Line, _, _, _, '"op":"reverse"')
       -> value(Line, Value), string_chars(Value, Chars), reverse(Chars, Reversed), string_chars(Result, Reversed)
       ;  value(Line, Result)
       ), format('{"ok":true,"engine":"prolog","value":"~s"}~n', [Result])
    ).

value(Line, Value) :-
    sub_string(Line, Before, _, _, '"value":"'), Start is Before + 9,
    sub_string(Line, Start, _, _, Rest), sub_string(Rest, End, _, _, '"'),
    sub_string(Rest, 0, End, _, Value), !.
value(_, '').
