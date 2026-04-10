program final;
type
    esquina = record
        calle: 1..100;
        avenida: 1..100;
    end;

    mensaje = record
        id: 1..10;
        flores: integer;
        papeles: integer;
        esquina: esquina;
    end;

    arbol = ^nodo;

    nodo = record
        m:mensaje;
        hI:arbol;
        hD:arbol;
    end;

    vector = array[1..10] of arbol;

procedure cargarMensaje(var m:mensaje);
begin
    writeln('Ingrese id del robot');
    readln(m.id);
    writeln('Ingrese flores');
    readln(m.flores);
    writeln('Ingrese papeles');
    readln(m.papeles);
    writeln('Ingrese avenida y calle');
    readln(m.esquina.avenida);
    readln(m.esquina.calle);
end;

procedure moduloA(var a:arbol);
var
    i:integer; m:mensaje;
begin
    for i:= 1 to 100 do begin
        cargarMensaje(m);
        guardarMensaje(a,m);
    end;
end;

procedure guardarMensaje(var a:arbol; m:mensaje);
begin
    if (a <> nil) then begin
        if (a^.m.flores > m.flores) then
            guardarMensaje(a^.hD, mensaje)
        else
            guardarMensaje(a^.hI, mensaje);
    end
    else
    begin
        new(a);
        a^.m:=mensaje;
        a^.hI:=nil;
        a^.hD:=nil;
    end;
end;

function contarFlores(a:arbol; inf,sup:integer):integer;
begin
    if(a<>nil)then begin
        if(a^.m.flores < inf) then
            contarFlores:= contarFlores(a^.hI, inf, sup)
        else
        if(a^.m.flores > sup) then
            contarFlores:= contarFlores(a^.hD, inf, sup)
        else
            contarFlores:= 1 + contarFlores(a^.hI, inf, sup) + contarFlores(a^.hD, inf, sup);
    end
    else
        contarFlores:= 0;
end;

procedure moduloB(a:arbol);
var valor1, valor2:integer;
begin
    writeln('ingrese un valor');
    readln(valor1);
    writeln('ingrese otro valor');
    readln(valor2);
    cantFlores:= contarFlores(a,valor1,valor2);
end;

procedure guardarMensaje2(a:arbol; m:mensaje);
begin
    if (a <> nil) then begin
        if (a^.m.flores < m.flores) then
            guardarMensaje2(a^.hD, mensaje)
        else
            guardarMensaje2(a^.hI, mensaje);
    end
    else
    begin
        new(a);
        a^.m:=mensaje;
        a^.hI:=nil;
        a^.hD:=nil;
    end;
end;

procedure recorrerArbol(a:arbol; var v:vector; valor:integer);
begin
    if (a<>nil) then begin
        if (a^.m.papeles > valor) then
            guardarMensaje2(v[a^.m.id], a^.m);
        recorrerArbol(a^.hI, v, valor);
        recorrerArbol(a^.hD, v, valor);
    end;
end;

procedure moduloC(a:arbol; var v:vector)
var 
    param:integer;
begin
    readln(param);
    recorrerArbol(a, v, param);
end;

var
    v:vector;
    a:arbol;
begin
    moduloA(a);
    moduloB(a);
    moduloC(a,v);
end.