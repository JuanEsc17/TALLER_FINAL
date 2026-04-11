program final;
type
    compra = record
        dni:integer;
        cant:integer;
        monto:real;
    end;

    info = record
        dni:integer;
        cant:integer;
        montoTotal:real;
    end;

    arbol = ^nodo;
    nodo = record
        i:info;
        hI:arbol;
        hD:arbol;
    end;

    lista = ^nodo2;
    nodo2 = record
        dni:integer;
        sig:lista;
    end;

procedure leerCompra(var c:compra);
begin
    writeln('dni');
    readln(c.dni);
    if(c.dni <> 0) then begin
        writeln('cant');
        readln(c.cant);
        writeln('monto');
        readln(c.monto);
    end;
end;

procedure guardarCompra(var a; dni:integer; monto:real);
begin
    if (a = nil) then begin
        new(a);
        a^.i.dni:= dni;
        a^.i.cant:= 1;
        a^.i.montoTotal:= monto;
        a^.hI:=nil;
        a^.hD:=nil;
    end else
    begin
        if (dni > a^.i.dni) then
            guardarCompra(a^.hD, dni, monto)
        else
            if (dni < a^.i.dni) then
                guardarCompra(a^.hI, dni, monto)
            else begin
                a^.i.cant:= a^.i.cant + 1;
                a^.i.montoTotal:= a^.i.montoTotal + monto;
            end;
    end;
end;

procedure moduloA(var a:arbol);
begin
    leerCompra(c);
    while(c.dni <> 0)do begin
        guardarCompra(a, c.dni, c.monto*cant);
        leerCompra(c);
    end;
end;

procedure insertarlista(var l:lista; dni:integer);
var
    nue:lista;
begin
    new(nue);
    nue^.dni:= dni;
    nue^.sig:= l;
    l^.sig:= nue;
end;

procedure crearLista(a:arbol; var l:lista; x:integer);
begin
    if (a <> nil) then begin
        crearLista(a^.hI, l, x);
        if (a^.i.cant > x) then
            insertarLista(l, a^.i.dni);
        crearLista(a^.hD, l, x);
    end;
end;

procedure moduloB(a:arbol; var l:lista);
var
    x:integer
begin
    writeln('ingrese un valor');
    readln(x);
    crearLista(a,l,x);
end;

procedure calcularInfo(a:arbol; dni:integer; var info:info);
begin
    if (a <> nil) then begin
        if (dni = a^.i.dni) then begin
            info:= a^.i
        end
        else
            if (a^.i.dni > dni) then
                calcularInfo(a^.hI, dni, info)
            else
                if (a^.i.dni < dni) then
                    calcularInfo(a^.hD, dni, info)
    end;
end;

procedure moduloC(a:arbol);
var
    dni:integer;
begin
    writeln('dni:');
    readln(dni);
    calcularInfo(a, dni);
end;

var
    a:arbol;
    l:lista;
Begin
    moduloA(a);
    moduloB(a,l);
    moduloC(a);
End.