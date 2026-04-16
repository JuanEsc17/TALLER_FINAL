program final;
type
    paquete = record
        cod: integer;
        dniEmisor: integer;
        dniReceptor: integer;
        cantObjetos: integer;
        peso: real;
    end;

    persona = record
        dni: integer;
        sumaPaquetes: integer;
        sumaPesos: real;
    end;

    arbol = ^nodo;
    nodo = record
        p:persona;
        hI:arbol;
        hD:arbol;
    end;

    lista = ^nodo2;
    nodo2 = record
        p:persona;
        sig:lista;
    end;

procedure leerPaquete(var p:paquete);
begin
    writeln('Ingrese codigo de envio');
    readln(p.cod);
    if p.cod <> 0 then begin
        writeln('Ingrese DNI del emisor');
        readln(p.dniEmisor);
        writeln('Ingrese DNI del receptor');
        readln(p.dniReceptor);
        writeln('Ingrese la cantidad de objetos');
        readln(p.cantObjetos);
        writeln('Ingrese el peso del paquete');
        readln(p.peso);
    end;
end;

procedure insertarPaquete(var a:arbol; p:paquete);
begin
    if a <> nil then begin
        if p.dniEmisor > a^.p.dni then 
            insertarPaquete(a^.hD, p)
        else if p.dniEmisor < a^.p.dni then
            insertarPaquete(a^.hI,p)
        else begin
            a^.p.sumaPaquetes:= a^.p.sumaPaquetes + 1;
            a^.p.sumaPesos:= a^.p.sumaPesos + p.peso;
        end;
    end else
    begin
        new(a);
        a^.p.dni:= p.dniEmisor;
        a^.p.sumaPaquetes:= 1;
        a^.p.sumaPesos:= p.peso;
        a^.hI:= nil;
        a^.hD:= nil;
    end;
end;

procedure armarArbol(var a:arbol);
var
    p:paquete;
begin
    leerPaquete(p);
    while p.cod <> 0 do begin
        insertarPaquete(a,p);
        leerPaquete(p);
    end;
end;

procedure agregarALista(var l:lista; p:persona);
var
    nue, ant, act:lista;
begin
    new(nue);
    nue^.p:= p;
    nue^.sig:= l;
    l:= nue;
end;

procedure armarLista(a:arbol; x:integer; var l:lista);
begin
    if (a <> nil) then begin
        armarLista(a^.hI,x,l);
        if a^.p.sumaPaquetes < x then
            agregarALista(l,a^.p);
        armarLista(a^.hD,x,l);
    end;
end;

procedure moduloB(a:arbol; var l:lista);
var
    x:integer;
begin
    writeln('Ingrese numero');
    readln(x);
    armarLista(a,x,l);
end;

procedure buscarDNI(a:arbol; d:integer; var p:persona; var ok:boolean);
begin
    if (a<>nil) and (ok) then begin
        if (a^.p.dni > d) then
            buscarDNI(a^.hI, d, p, ok)
        else
            if (a^.p.dni < d) then
                buscarDNI(a^.hD, d, p, ok)
            else
                if (a^.p.dni = d) then begin
                    p:= a^.p;
                    ok:= false
                end;
    end;
end;

procedure moduloC(a:arbol; var p:persona);
var
    d:integer; ok:boolean;
begin
    writeln('Ingrese un DNI');
    readln(d);
    ok:= true;
    buscarDNI(a,d,p,ok);
    if (not ok) then begin
        writeln('DNI: ', p.dni);
        writeln('Suma de paquetes: ', p.sumaPaquetes);
        writeln('Suma de pesos: ', p.sumaPesos);
    end
    else
    begin
        writeln('Ese DNI no existe');
    end;
end;

var
    a:arbol;
    l:lista;
    p:persona;
begin
    a:=nil;
    l:= nil;
    armarArbol(a);
    moduloB(a,l);
    moduloC(a,p);
end.
