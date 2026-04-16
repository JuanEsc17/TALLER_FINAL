program final
type
    vehiculo = record
        patente: String;
        marca: String;
        anio: integer;
        valorFiscal: real;
        DNI: integer
    end;

    arbol = ^nodo;
    nodo = record
        v:vehiculo;
        hI:arbol;
        hD:arbol;
    end;

    lista = ^nodo2;
    nodo2 = record
        v:vehiculo;
        sig:lista;
    end;

procedure leerVehiculo(var v:vehiculo);
begin
    writeln('Ingrese patente: ');
    readln(v.patente);
    if (v.patente <> 'ZZZ') then begin
        writeln('ingrese marca');
        readln(v.marca);
        writeln('ingrese año de fabricacion');
        readln(v.anio);
        writeln('ingrese valor fiscal');
        readln(v.valorFiscal);
        writeln('ingrese DNI');
        readln(v.DNI);
    end;
end;

procedure agregarAArbol(var a:arbol; v:vehiculo);
begin
    if (a = nil) then begin
        new(a);
        a^.v:=v;
        a^.hI:=nil;
        a^.hD:=nil;
    end
    else
    begin
        if (a^.v.valorFiscal > v.valorFiscal) then
            agregarAArbol(a^.hI,v)
        else
            agregarAArbol(a^.hD,v);
    end;
end;

function contarEntreValores(a:arbol;v1,v2:integer): integer;
begin
    if (a = nil) then
        contarEntreValores:= 0;
    else
    begin
        if (a^.v.valorFiscal < v1) then
            contarEntreValores:= contarEntreValores(a^.hI, v1, v2)
        else
            if (a^.v.valorFiscal > v2) then
                contarEntreValores:= contarEntreValores(a^.hD, v1, v2)
            else
                contarEntreValores:= 1 + contarEntreValores(a^.hI, v1, v2) + contarEntreValores(a^.hD, v1, v2); 
    end;
end;

procedure moduloB(a:arbol; var cant:integer);
begin
    valor1, valor2:integer;
begin
    writeln('Ingrese valor 1 y 2');
    readln(valor1);
    readln(valor2);
    cant:= contarEntreValores(a,valor1,valor2);
end;

procedure agregarALista(var l:lista; v:vehiculo);
var
    aux:lista;
begin
    new(aux);
    aux^.v:=v;
    aux^.sig:=l;
    l:= aux;
end;

procedure crearLista(a:arbol; anio:integer; var l:lista);
begin
    if (a <> nil) then begin
        crearLista(a^.hI,anio,l);
        if (a^.v.anio < anio) then
            agregarALista(l,a^.v);
        crearLista(a^.hD,anio,l)
    end;
end;

procedure moduloC(a:arbol; var l:lista);
var
    anio:integer;
begin
    writeln('Ingrese anio');
    readln(anio);
    crearLista(a,anio,l);
end;

procedure armarArbol(var a:arbol);
var
    v:vehiculo;
begin
    leerVehiculo(v);
    while(v.patente <> 'ZZZ') do begin
        agregarAArbol(a,v);
        leerVehiculo(v);
    end;
end;

var
    a:arbol;
    l:lista;
    cant:integer;
begin
    a:=nil;
    l:=nil;
    armarArbol(a);
    moduloB(a,cant);
    moduloC(a,l);
end.