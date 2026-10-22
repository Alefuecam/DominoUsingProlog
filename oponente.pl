
% Modifica la base de datos dinamica para fijar lasQueNoPudo con Nuevas.
% setLasQueNoPudo(i):
setLasQueNoPudo(Nuevas):-
    retractall(lasQueNoPudo),
    asserta((lasQueNoPudo(Nuevas):-!)).

% Elimina la ficha(A,B) de las que no pudo.
% quitarDeLasQueNoPudo(i):
quitarDeLasQueNoPudo(ficha(A,B)):-
    lasQueNoPudo(L),
    delete(L,ficha(A,B),Lnueva),
    setLasQueNoPudo(Lnueva),
    !.
% sumarFichasContrincante(i):
sumarFichasOp(Cuanto):-
    nFichasContrincante(N),
    Temp is N+Cuanto,
    retractall(nFichasContrincante),
    asserta((nFichasContrincante(Temp):-!)).

% Insertar ficha a mis fichas y quitar de posiblesFichasOp y de
% lasQueNoPudo. nosotrosComemos(i):
nosotrosComemos(ficha(A,B)):-
    insertarMiFicha(A,B),
    quitarDeLasQueNoPudo(ficha(A,B)),
    quitarFichaOp(ficha(A,B)).

% Si el contrincante se queda con por lo menos una ficha, puede que haya comido una ficha
% previamente eliminada. Entonces agregamos lasQueNoPudo a posiblesFichasContrincante.
% Cuando el contrincante no tiene para poner no puede tener las fichas que se podrian poner.
% Eliminamos estas fichas de posiblesFichasContrincante y las guardamos en lasQueNoPudo.
% contrincanteCome(i):
contrincanteCome(CuantasSeQueda):-
    CuantasSeQueda>0,  %Si se queda con por lo menos una hacer lo siguiente
    posiblesFichasOp(Fichas),
    lasQueNoPudo(LasQueNoPasada),
    append(Fichas,LasQueNoPasada,Temp),
    setFichasOp(Temp), %Le agregamos lasQueNoPudo anterior a las fichasPosibles del contrincante
    fichasQueOpPuedePonerSinExtremos(Aquitar),
    exclude(member(Aquitar),Temp,Nuevas),
    setFichasOp(Nuevas),
    setLasQueNoPudo(Aquitar),
    sumarFichasOp(CuantasSeQueda),
    !.
%Si no se queda con ninguna solo agregamos fichasQueContrincantePuedePoner a lasQueNoPudo.
contrincanteCome(CuantasSeQueda):-
    sumarFichasOp(CuantasSeQueda),
    posiblesFichasOp(Fichas),
    fichasQueOpPuedePonerSinExtremos(Aquitar),
    exclude(member(Aquitar),Fichas,Nuevas),
    setFichasOp(Nuevas),
    lasQueNoPudo(LasQueNoPasada),
    append(Aquitar,LasQueNoPasada,Temp),
    setLasQueNoPudo(Temp),
    sumarFichasOp(CuantasSeQueda),
    !.
