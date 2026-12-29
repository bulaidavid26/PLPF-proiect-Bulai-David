% Datele produselor
% produs(Nume, Categorie, Pret).

produs(ciocan, scule, 45.5).
produs(bormasina, electrice, 389).
produs(surubelnita, scule, 20).
produs(furtun, gradina, 79).

% Produsele din cos
% in_cos(Nume, Cantitate).

in_cos(ciocan, 2).
in_cos(bormasina, 1).
in_cos(surubelnita, 3).

% P1. Valoarea unui produs din cos
valoare_produs(Nume, Valoare) :-
    produs(Nume, _, Pret),
    in_cos(Nume, Cantitate),
    Valoare is Pret * Cantitate.

% P2. Totalul intregului cos
total_cos(Total) :-
    findall(Valoare,
            valoare_produs(_, Valoare),
            Lista),
    sum_list(Lista, Total).

% P3. Verificarea livrarii gratuite
livrare_gratuita :-
    total_cos(Total),
    Total >= 200.

% Bonus. Numarul total de bucati
total_bucati(Total) :-
    findall(Cantitate,
            in_cos(_, Cantitate),
            Lista),
    sum_list(Lista, Total).

% Testarea tuturor cerintelor
teste :-
    valoare_produs(ciocan, V),
    write('P1. Valoare ciocan: '), writeln(V),

    total_cos(T),
    write('P2. Total cos: '), writeln(T),

    write('P3. Livrare gratuita: '),
    (livrare_gratuita -> writeln(da); writeln(nu)),

    total_bucati(B),
    write('Bonus. Total bucati: '), writeln(B).