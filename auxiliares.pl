
instrucciones():-
    write("Escribe info. para ver la situacion actual del tablero \n
    Escribe yo. cuando sea tu turno y contrincante. cuando le toque a otro
    \n para comer escribe comemos.\n
    Recuerda que en la terminal todo comando debe terminar con un punto \n
    Cunado insertes o pongas una ficha, recuerda que debes ingresar lado por lado
    \n primero poniendo el lado menor").


info():-
    misFichas(F),
    posiblesFichasOp(Fc),
    lasQueNoPudo(Np),
    nl,
    write("Mis Fichas "),length(F,L1),write("("),write(L1),write("): "),write(F),nl,
    write("Posibles del contrincante: "),
    length(Fc,L2),write("("),write(L2),write("): "),write(Fc),nl,
    write("nFichasContrincante: "),nFichasContrincante(N),write(N),nl,
    write("lasQueNoPudo: "),write(Np),nl,
    write("Extremo 1: "),extremo1(X1),write(X1),nl,
    write("Extremo 2: "),extremo2(X2),write(X2),nl,nl.

% Imprime una ficha.
% imprimeFicha(i):
imprimeFicha(ficha(A,B)):-
    write("Ficha: "),
    write(A),write(","),
    write(B).
% Imprime una ficha y su lado de "adentro".
% imprimeFicha(i,i):
imprimeFicha(ficha(A,B),Adentro):-
    imprimeFicha(ficha(A,B)),
    write(" con adentro: "),
    write(Adentro).


% Pregunta por I fichas al usuario y las inserta en misFichas.
% preguntarPorMisFichas(i):
preguntarPorMisFichas(0):-!.
preguntarPorMisFichas(I):-
    write("\n Ficha " ), write(I), write(" a insertar"),nl,
    write("\tPrimer lado: "),read(A),
    write("\nSegundo lado: "),read(B),
    insertarMiFicha(A,B),
    Temp is I-1,
    preguntarPorMisFichas(Temp),
    !.

% comemos.
comemos:-
    write("Cuantas fichas comimos? "),read(Cuantas),nl,
    write("Ok inserta las fichas comidas."),nl,
    preguntarPorMisFichasComidas(Cuantas),nl,
   % write("Ponemos despeus de comer? (y/n):"),
    %read(PodemosDespues),
   % ponemosDespues(PodemosDespues),
    !.
% Si ponemos despues de comer, pregutamos cual y la ponemos.
% ponemosDespues(i):
ponemosDespues('y'):-
    write("Inserta la ficha  a jugar despues de comer."),nl,nl,
    write("\tPrimer lado: "),read(A),nl,
    write("\tSegundo lado: "),read(B),nl,
    write("\tCon que numero adentro: "),read(Adentro),
    nosotrosPonemos(ficha(A,B),Adentro),
    !.
ponemosDespues(_):-!.

% Pregunta por las fichas que comemos y llama nosotrosComemos.
% preguntarPorMisFichasComidas(i):
preguntarPorMisFichasComidas(0):-!.
preguntarPorMisFichasComidas(I):-
    write("Ficha "),write(I),write(" a insertar."),nl,nl,
    write("\tPrimer lado: "),read(A),nl,
    write("\tSegundo lado: "),read(B),nl,
    nosotrosComemos(ficha(A,B)),
    Temp is I-1,
    preguntarPorMisFichasComidas(Temp),
    !.
% Mtemeos nuestras fichas, llena las del oponente

juego:-
    write("Hola, nuevo juego de domino, escribe intstrucciones. para mas informacion\n\nIngresa nuestras 7 fichas, :\n"),nl,
    preguntarPorMisFichas(7),
    llenarFichasOp(),
    write("Empieza contrincante? (y/n): "),read(EmpiezaCont),
    primeraJugadaCont(EmpiezaCont),
    info().
juego.
% Si el contrincante juega primero ponemos la ficha que juega.
% primeraJugadaCont(i):
primeraJugadaCont('y'):-
    write("Inserta la ficha que el cont. juega en el primer turno."),nl,
    write("\tPrimer lado: "),read(A),nl,
    write("\tSegundo lado: "),read(B),nl,
    contrincantePone(ficha(A,B),A),
    !.
primeraJugadaCont('n'):-
    write("Empezamos nosotros con movida forzada (mula mas alta, etc.)? (y/n): "),read(EmpiezoForzado),
    primeraJugadaNosotros(EmpiezoForzado),
    !.

% Si nosotros empezamos con jugada forzada (por mula mas alta, etc.),
% preguntamos por la ficha y la jugamos.
% primeraJugadaNosotros(i):
primeraJugadaNosotros('y'):-
    write("Inserta la ficha que tenemos que jugar."),nl,
    write("\tPrimer lado: "),read(A),nl,
    write("\tSegundo lado: "),read(B),nl,
    nosotrosPonemos(ficha(A,B),A),
    !.
primeraJugadaNosotros('y'):-!.

% Pregunta que accion realiza el oponente
op:-
    write("Que hace el contrincante (juega/come/pasa): "),
    read(Accion),
    accionOp(Accion).
op.

% Actualizaciones a realizar si contrincante juega/come/pasa.
% accionContrincante(i):
accionOp('juega'):-
    write("Inserta la ficha que el cont. juega."),nl,
    write("\tPrimer lado: "),read(A),nl,
    write("\tSegundo lado: "),read(B),nl,
    write("\tLado que pone adentro: "),read(Adentro),nl,
    contrincantePone(ficha(A,B),Adentro),
    !.
accionOp('come'):-%AQUI hay que agregar ficha a una bas3 de datos
    write("Con cuantas fichas come el contrincante en TOTAL? "),nl,
    read(Cuantas),
    contrincanteCome(Cuantas),
    write("Tira despues de comer? (y/n): "),nl,
    read(Tira),
    contrincanteTira(Tira),
    !.
accionOp('pasa'):-
    write("Ok contrincante pasa"),nl,
    contrincanteCome(0),
    !.
contrincanteTira('y'):-
    accionOp('juega'),
    !.
