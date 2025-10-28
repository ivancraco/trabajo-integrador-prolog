% cargar_datos.pl
:- use_module(library(csv)).
:- use_module(library(date)).
:- dynamic planeta/2.

cargar_planetas :-
    csv_read_file('D:/Ivan/Downloads/planetas.csv', [Header|Filas], [functor(planeta)]),
    retractall(planeta(_,_)),
    maplist(assert, Filas),          % maplist aplica un predicado a cada elemento de una lista
    writeln('Planetas cargados.'), writeln(Header), imprimir_lista(Filas).

imprimir_lista([]).
imprimir_lista([Cabeza|Cola]) :-
    writeln(Cabeza),
    imprimir_lista(Cola).
    
% Reglas que definen las distintas condicones de vida
vida_basica(Planeta) :-
     planeta(Planeta, tiene_atmosfera),
     planeta(Planeta, tiene_agua_liquida),
     planeta(Planeta, tiene_elementos_biogenicos).

vida_compleja(Planeta) :-
     vida_basica(Planeta),
     planeta(Planeta, tiene_evolucion_biologica),
     planeta(Planeta, tiene_evolucion_biologica),
     planeta(Planeta, tiene_superficie_solida).

vida_inteligente(Planeta) :-
     vida_compleja(Planeta),
     planeta(Planeta, tiene_tecnologia).
     
habitable(Planeta) :-
     planeta(Planeta, tiene_atmosfera),
     planeta(Planeta, tiene_magnetosfera),
     planeta(Planeta, tiene_gravedad_estable),
     planeta(Planeta, tiene_ciclo_dia_noche).

civilizacion_avanzada(Planeta) :-
     vida_inteligente(Planeta),
     habitable(Planeta),
     planeta(Planeta, tiene_luz_solar).

% Condiciones de vida como hechos
condiciones(vida_basica).
condiciones(vida_compleja).
condiciones(vida_inteligente).
condiciones(habitable).
condiciones(civilizacion_avanzada).

% Inferencia bidireccional a partir de las reglas y los hechos
inferir(Condiciones, Planeta) :-
     condiciones(Condiciones),
     Regla =.. [Condiciones, Planeta],   % construye el término dinámicamente, ej: vida_inteligente(Planeta)
     call(Regla).                        % evalúa la regla


