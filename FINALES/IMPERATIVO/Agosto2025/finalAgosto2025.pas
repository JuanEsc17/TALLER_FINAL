program final;
type
	encomienda = record
		dniEmisor: integer;
		dniReceptor: integer;
		destino: String;
		peso: real;
	end;
	
	ciudad = record
		ciudad: String;
		sumaPesos: real;
		cantEncomiendas: integer;
	end;
	
	arbol = ^nodoA;
	nodoA = record
		c:ciudad;
		hI: arbol;
		hD: arbol;
	end;
	
	lista = ^nodoL;
	nodoL = record
		c:ciudad;
		sig:lista;
	end;
	
procedure leerEncomienda(var e:encomienda);
begin
	writeln('ingrese peso');
	readln(e.peso)
	if e.peso <> 0 then begin
		writeln('ingrese dni emisor');
		readln(e.dniEmisor);
		writeln('ingrese dni receptor');
		readln(e.dniReceptor);
		writeln('ingrese destino');
		readln(e.destino);
	end
end;

procedure cargarArbol(var a:arbol; c:string; p:real);
begin
	if (a<>nil) then
	begin
		if (a^.c.ciudad > c) then
			cargarArbol(a^.hI, c, p)
		else
		if (a^.c.ciudad < c) then
			cargarArbol(a^.hD, c, p)
		else begin
			a^.c.sumaPesos:= a^.c.sumaPesos + p;
			a^.c.cantEncomiendas:= a^.c.cantEncomiendas + 1;
		end;
	end
	else begin
		new(a);
		a^.c.sumaPesos:= p;
		a^.c.cantEncomiendas:= 1;
		a^.c.ciudad:= c;
		a^.hI:= nil;
		a^.hD:= nil;
	end;
end;

procedure moduloA(var a:arbol);
var
	e:encomienda;
begin
	leerEncomienda(e);
	while(e.peso <> 0) do begin
		cargarArbol(a, e.destino, e.peso);
		leerEncomienda(e);
	end;
end;

procedure insertarOrdenado(var l:lista; c:ciudad);
var
	ant, act, nue:l;
begin
	new(nue);
	nue^.c:= c;
	ant:= l;
	act:= l;
	while (act <> nil) and (act^.c.sumaPesos < c.sumaPesos) do begin
		ant:= act;
		act:= act^.sig;
	end;
	if (act = ant) then
		l:= nue
	else
		ant^.sig:= nue;
	nue^.sig:= act;
end;

procedure crearLista(a:arbol; var l:lista; x:integer);
begin
	if (a<>nil) then begin
		crearLista(a^.hI, l, x);
		if (a^.c.cantEncomiendas > x) then
			insertarOrdenado(l, a^.c);
		crearLista(a^.hD, l, x);
	end;
end;

procedure moduloB(a: arbol; var l:lista);
var
	x:integer;
begin
	writeln('Ingrese un valor X: ');
	readln(x);
	crearLista(a,l,x);
end;

procedure buscarCiudad(a:arbol; var c:ciudad; n:String);
begin
	if(a<>nil) then begin
		if (a^.c.ciudad = n) then
			c:= a^.c
		else 
			if (a^.c.ciudad < n) then
				buscarCiudad(a^.hD, c, n)
			else 
				buscarCiudad(a^.hI, c, n);
	end else
	begin
		writeln('Ciudad no encontrada');
		c.ciudad:= '';
		c.sumaPesos:= 0;
		c.cantEncomiendas:= 0;
	end;
end;

procedure moduloC(a:arbol; var c:ciudad);
var
	n:string;
begin
	writeln('Ingrese nombre de ciudad');
	readln(n);
	aux:= true;
	buscarCiudad(a,c,n);
end;
