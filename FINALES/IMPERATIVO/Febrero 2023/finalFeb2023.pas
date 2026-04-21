program final;
type
	alumno = record
		nombre: String;
		dni: integer;
		puntaje: real;
	end;
	
	arbol = ^nodo1;
	nodo1 = record
		a:alumno;
		hI:arbol;
		hD:arbol;
	end;

procedure leerAlumno(var a:alumno);
begin
	writeln('Ingrese dni: ');
	readln(a.dni);
	if (a.dni <> 0) then begin
		writeln('Ingrese nombre y apellido: ');
		readln(a.nombre);
		writeln('Ingrese puntaje');
		readln(p.puntaje);
	end;
end;

procedure cargarArbol(var a:arbol; al:alumno);
begin
	if (a<>nil) then
	begin
		if (a^.a.puntaje > al.puntaje) then
			cargarArbol(a^.hI,al)
		else
			cargarArbol(a^.hD,al)
	end else
	begin
		new(a);
		a^.a:=al;
		a^.hI:=nil;
		a^.hD:=nil;
	end;
end;

procedure moduloA(var a:arbol);
var
	al:alumno;
begin
	leerAlumno(al);
	while(al.dni <> 0)do begin
		cargarArbol(a,al);
		leerAlumno(al);
	end;
end;

procedure agregarALista(var l:lista; al:alumno);
var
	aux:lista;
begin
	new(aux);
	aux^.a:=al;
	aux^.sig:= l;
	l:= aux;
end;

procedure crearLista(a:arbol; var l:lista; p1,p2:real);
begin
	if (a<> nil) then begin
		if(a^.a.puntaje > p1) then
			crearLista(a^.hI, l, p1,p2);
		if (a^.a.puntaje > p1) and (a^.a.puntaje < p2) then
			agregarALista(l, a^.a);
		if(a^.a.puntaje < p2) then
			crearLista(a^.hD, l, p1, p2);
	end;
end;

procedure moduloB(a:arbol; var l:lista);
var
	p1,p2:real;
begin
	writeln('Ingrese puntaje 1');
	readln(p1);
	writeln('Ingrese puntaje 2');
	readln(p2);
	crearLista(a,l,p1,p2);
end;

procedure moduloC(a:arbol; var min:integer; var punt:real);
begin
	if (a<>nil) then begin
		moduloC(a^.hI, min);
		if (a^.a.dni < min) then
		begin
			min:= a^.a.dni;
			punt:= a^.a.puntaje;
		end;
		moduloC(a^.hD, min);
	end
end;
