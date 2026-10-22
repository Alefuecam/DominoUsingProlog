
%Read me
% este programa simula un juego de domino de dos jugadores, a uno de
% estos jugadores siempre se le sugiere que ficha poner, basandonos en
% una funcion heuristica y el algoritmo poda alfa beta. La funcion
% heuristica es simple, pues al llegar a un nodo terminal asigna el
% valor de 100 si es un escenario de victoria, 0 si es escenario de
% perdida y en otros casos se basa la respuesta en la cantidad de fichas
% que tenga el oponente, pues nos conviene que tenga mas.
% Se tienen que seguir las instrucciones al pie de la letra, ya que el
% programa no detecta errores obvios, es decir, si decido jugar aunque
% ya no tenga fichas el programa lo permite.
% De igual manera las fichas deben ser ingresadas por el numero de sus
% lados, pero siempre poniendo el lado menor primero. Esto porque en
% nuestro programa la ficha 3,4 no es lo mismo que la ficha 4,3. Las
% fichas que dimos de alta van del 0,0 al 6,6 siempre respetando el
% siguiemte formato: x,y x<=y
% En cualquier momento del juego el programa sabe los valores de los
% extremos, las fichas que tiene el jugador, las fichas que podria tener
% el oponente, y las fichas que el oponente no puede tener.
library(lists).
library(apply).

:- dynamic misFichas /1.
:- dynamic posiblesFichasOp /1.
:- dynamic lasQueNoPudo /1. %cuando oponente come
:- dynamic nFichasContrincante /1.
:- dynamic extremo1 /1.
:- dynamic extremo2 /1.

:- dynamic mejorMovida /2. % sugerencia del minimax

% importamos archvios
:- [fichas,oponente,tablero,auxiliares].
%inicializo bases de conocmiento dinamicas
misFichas([]):-!.
posiblesFichasOp([]):-!.
nFichasContrincante(7):-!. % empieza con 7 fichas
lasQueNoPudo([]):-!. %

maxProfundidad(9):-!. % La profundidad a la cual aplicar la heuristica en el MINIMAX.

mejorMovida(ficha(-1,-1),-1):-!. % La mejor movida para MAX encontrada durante el MINIMAX.

extremo1(-1):-!. % -1 Indica que los extremos empiezan vacios.
extremo2(-1):-!.


% juega, juega(i).
% Funcion wrapper a usar en la interface.
juega():-
    fichasQuePodemosPoner(Disp),
    %write("uno"),
    juega(Disp).
% Si no hay fichas disponobles
juega([]):-
    write('tienes que comer o pasar'),
    !.
% Si solo tenemos una ficha para poner la ponemos.
juega([[ficha(A,B),Adentro]]):-
    write('Poner '),
    imprimeFicha(ficha(A,B),Adentro),write(" (unica opcion)"),nl,
    %nosotrosPonemos(ficha(A,B),Adentro),
    !.
% Si solo tenemos mas de una ficha para poner realizamos minimax y
% jugamos la mejor jugada encontrada.
juega([[ficha(A,B),Adentro]|_]):-

    %write("dos"),
    maxValue(0,1,0,M,false),%llamada al minimax
    %write("tres"),
    mejorMovida(ficha(A,B),Adentro),%recomendacion del mini max
    write('Poner '),imprimeFicha(ficha(A,B),Adentro),
    write(' (valor: '),write(M),write(')'),nl,
    %nosotrosPonemos(ficha(A,B),Adentro),
    !.
yo:-
    write("Que hago yo (juego/come/pasa): "),
    read(Accion),
    accionYo(Accion).
yo.
accionYo('juego'):-
    write(" tus fichas disponibles son: "),
    fichasQuePodemosPoner(Disp),
    write(Disp),
    juega(Disp),
    write("Inserta la ficha que juegas."),nl,
    write("\tPrimer lado: "),read(A),nl,
    write("\tSegundo lado: "),read(B),nl,
    write("\tLado que pone adentro: "),read(Adentro),nl,
    nosotrosPonemos(ficha(A,B),Adentro),
    !.
accionYo('come'):-%AQUI hay que agregar ficha a una bas3 de datos
   % write("Con cuantas fichas comi en en TOTAL? "),nl,
   % read(Cuantas),
    comemos,%contrincanteCome(Cuantas),
    write("Tiras despues de comer? (y/n): "),nl,
    read(Tira),
    yoTiro(Tira),
    !.
accionYo('pasa'):-
    write("Ok pasas"),nl,
    %contrincanteCome(0),
    !.
yoTiro('y'):-
    accionYo('juego'),
    !.

% El valor minimax para MAX como funcion de Alpha, Beta, Profundidad y si el AnteriorPaso.
% maxValue(i,i,i,o,i):
maxValue(_,_,Profundidad,Res,AnteriorPaso):-
    fichasQuePodemosPoner(Disp),
    esHoja(Disp,Profundidad,Res,AnteriorPaso), % Checamos si paramos la busqueda
    !.
maxValue(Alpha,Beta,Profundidad,Res,_):-
    fichasQuePodemosPoner(Disp),
    length(Disp,L),
    ProfundidadTemp is Profundidad+1,
    (
        % Si no tenemos para poner (y el anterior no paso - terminalTest), pasamos.
        L=:=0 -> minValue(Alpha,Beta,ProfundidadTemp,Res,true);
        maxValue(Disp,0,Alpha,Beta,Profundidad,Res)
    ),
    !.
% Llegamos al final de los disponibles. Resp es V.
maxValue([],V,_,_,_,V):-!.
maxValue([[ficha(A,B),Adentro]|Resto],V,Alpha,Beta,Profundidad,Res):-
    nosotrosPonemos(ficha(A,B),Adentro), % Ponemos la ficha
    ProfundidadTemp is (Profundidad+1),
    minValue(Alpha,Beta,ProfundidadTemp,Temp,false), % Guardamos el valor minimax MIN en Temp
    revertirNuestraPuesta(ficha(A,B),Adentro), % Revertimos la puesta
    Vtemp is max(V,Temp), % Actualizamos el valor de V
    actualizarMejorMovida(Profundidad,Temp,V,ficha(A,B),Adentro), % Actualizamos la mejor movida para MAX
    (
        % Si V>=Beta "regresamos" V y si no ponemos la siguiente ficha disponible.
        Vtemp>=Beta -> Res is Vtemp;
        AlphaTemp is max(Alpha,Vtemp),
        maxValue(Resto,Vtemp,AlphaTemp,Beta,Profundidad,Res)
    ),
    !.

% Actualiza el valor de mejorMovida en la base de conocimientos dinamica
% si Profundidad = 0 y Temp > V.
% actualizarMejorMovida(i,i,i,i,i):
actualizarMejorMovida(Profundidad,Temp,V,ficha(A,B),Adentro):-
    Profundidad=:=0,
    imprimeFicha(ficha(A,B),Adentro),write(" temp:"),write(Temp),write(" v:"),write(V),nl,
    Temp>=V,
    setMejorMovida(ficha(A,B),Adentro),
    !.
actualizarMejorMovida(_,_,_,_,_):-!.


% El valor minimax para MIN como funcion de Alpha, Beta, Profundidad y si el AnteriorPaso.
% minValue(i,i,i,o,i):
minValue(_,_,Profundidad,Res,AnteriorPaso):-
    fichasQueOpPuedePoner(Disp),
    esHoja(Disp,Profundidad,Res,AnteriorPaso), % Checamos si paramos la busqueda
    !.
minValue(Alpha,Beta,Profundidad,Res,_):-
    fichasQueOpPuedePoner(Disp),
    length(Disp,L),
    ProfundidadTemp is Profundidad+1,
    (
        % Si no podemos poner (y el anterior no paso - ), pasamos.
        L=:=0 -> maxValue(Alpha,Beta,ProfundidadTemp,Res,true);
        minValue(Disp,1,Alpha,Beta,Profundidad,Res)
    ),
    !.
% Llegamos al final de los disponibles. Res es V.
minValue([],V,_,_,_,V):-!.
minValue([[ficha(A,B),Adentro]|Resto],V,Alpha,Beta,Profundidad,Res):-
    contrincantePone(ficha(A,B),Adentro), % Ponemos ficha.
    ProfundidadTemp is (Profundidad+1),
    maxValue(Alpha,Beta,ProfundidadTemp,Temp,false), % Guardamos el valor minimax para MAX en Temp.
    revertirPuestaContrincante(ficha(A,B),Adentro), % Revertimos la puesta.
    Vtemp is min(V,Temp), % Actualizamos el valor de V.
    (
        % Si V <= Alpha, "regresa" V. Si no, itera con la siguiente ficha disponible.
        Vtemp=<Alpha -> Res is Vtemp ;
        BetaTemp is min(Beta,Vtemp),
        minValue(Resto,Vtemp,Alpha,BetaTemp,Profundidad,Res)
    ),
    !.
% Determina si paramos la busqueda y la utilidad de ser el caso.
% esHoja(i,i,o,i):
% Si llegamos a la profundidad maxima terminamos la busqueda y aplicamos la heuristica.
esHoja(_,Profundidad,Res,_):-
    maxProfundidad(M),
    Profundidad>=M,
    heuristica(Profundidad,Res),
    !.
% Si ya no tenemos fichas ganamos y la utilidad es 100.
esHoja(_,_,Res,_):-
    misFichas(F),
    length(F,L),
    L=:=0,
    Res is 1,
    !.
% Si el contrincante ya no tiene fichas perdemos y la utilidad es 0.
esHoja(_,_,Res,_):-
    nFichasContrincante(L),
    L=:=0,
    Res is 0,
    !.
% Si no tenemos para poner y el anterior paso empatamos y la utilidad es 0.5
esHoja([],_,Res,true):-
    Res is 0.5, % empate
    !.
% Si no tenemos para poner y el anterior no paso (si no seria empate)y
% todavia hay fichas en el pozo deberiamos de tomar del pozo (hacer
% simulaciones) aplicamos la heuristica.
esHoja([],Profundidad,Res,false):-
    posiblesFichasOp(Posibles),
    length(Posibles,Npos),
    nFichasContrincante(N),
    FichasEnPozo is (Npos-N),
    FichasEnPozo>0,
    heuristica(Profundidad,Res), % En lugar de pasar aplicamos heuristica.
    !.



% La funcion heuristica.
% heuristica(i,i):
% es temporal, ya que es muy simple, simplemente mos basamos
% en el numero de fichas que le quedan al oponente despues de la
% simulacion
% pues nos conviene que le queden varias fichas
heuristica(_,Res):-
    misFichas(Mis),
    nFichasContrincante(Lc),
    length(Mis,Lm),
    Res is Lm/(Lc+Lm).

