clear_in_N(0, Grid, _), 
    is_empty(Grid),
    !.

clear_in_N(N, Grid, Size) :-
    N1 is N - 1,
    can_transform(Grid, NextGrid, Size),
    clear_in_N(N1, NextGrid, Size).

is_empty_grid(Grid) :-
    maplist(is_empty_row, Grid).

is_empty_row(Row) :-
    maplist(is_blank, Row).

is_blank(Char) :-
    Char = '_'.

can_transform(Base, Target, Size) :- 
    nth(I, Base, Row),
    nth(J, Row, _),
    can_expand(Base, I, J, Size),
    expands(Base, I, J, Target, Size).

can_expand(Matrix, I, J, Size) :-
    right_clear(Matrix, I, J, Size),
    top_clear(Matrix, I, J, Size),
    is_char(Matrix, I, J, 'x').

right_is(_, _, S, _, S).
right_is(Matrix, I, J, C, Size) :- 
    nth(I, Matrix, Row),
    J1 is J + 1,
    is_char(Matrix, I, J1, C).

top_is(_, 1, _, _, _).
top_is(Matrix, I, J, C, Size) :- 
    I1 is I - 1,
    is_char(Matrix, I1, J, C).

is_char(Matrix, I, J, C) :-
    nth(I, Matrix, Row),
    nth(J, Row, Elem),
    Elem = C.

expands(Base, I, J, Target, Size) :-
    is_char(Target, I, J, '_'),
    right_is(Target, I, J, 'x', Size),
    top_is(Target, I, J, 'x', Size),
    rest_equal(Base, Target, I, J, Size).

rest_equal(Base, Target, I, J, Size) :-
    forall(other_index(I, J, I_, J_), match_at(Base, Target, I_, J_)).

other_index(I, J, I_, J_) :-
    between(1, Size, I_),
    between(1, Size, J_),
    I1 is I - 1,
    J1 is J - 1,
    not(I_ = I, J_ = J),
    not(I_ = I1, J_ = J),
    not(I_ = I, J_ = J1).

match_at(Base, Target, I, J) :-
    nth(I, Base, BaseRow),
    nth(J, BaseRow, BaseElem),
    nth(I, Target, TargetRow),
    nth(J, TargetRow, TargetElem),
    BaseElem = TargetElem.
