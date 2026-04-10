program ej1;
const
	dimF = 50;
type
	dias = 0..31;
	//codRango = 0..15; no me deja usar esto con el random
	cantMax = 1..99;
	venta = record
		dia: dias;
		cod: integer;
		cant: cantMax;
	end;
	
	vector = array[1..dimF] of venta;

// a

procedure NumAleatorio(var num:integer);
begin
	num := random(15) + 1;
end;

procedure leer(var v:venta);
begin
	writeln('Ingrese dia:');
	readln(v.dia);
	if(v.dia <> 0) then begin
		NumAleatorio(v.cod);
		writeln('Ingrese cantidad:');
		readln(v.cant);
	end;
end;

procedure cargarVector(var v:vector; var dimL:integer);
var
	vent:venta;
begin
	leer(vent);
	while(vent.dia <> 0) and (dimL < dimF) do begin
		dimL:= dimL + 1;
		v[dimL]:= vent;
		leer(vent);
	end;
end;

// b

procedure imprimir(v:vector; dimL:integer);
var i:integer;
begin
	for i:= 1 to dimL do begin
		writeln('Codigo: ', v[i].cod);
		writeln('Dia: ', v[i].dia);
		writeln('Cant: ', v[i].cant);
		writeln('///////////////////////');
	end;
end;

// c

procedure ordenar(var v:vector; dimL:integer);
var
	i,j:integer; act:venta;
begin
	for i:= 2 to dimL do begin
		act:=v[i];
		j:= i-1;
		while(j>0) and (v[j].cod > act.cod) do begin
			v[j+1]:= v[j];
			j:= j-1;
		end;
		v[j+1]:=act;
	end;
end;

// e

procedure eliminar(var v:vector; var dimL:integer; inf, sup:integer);
var
	ini, fin, i:integer;
	aBorrar: integer;
begin
	ini:= 1;
	while(ini <= dimL) and (v[ini].cod < inf) do ini:= ini+1;
	fin:= ini;
	while(fin <= dimL) and (v[fin].cod <= sup) do fin:=fin+1;
	aBorrar:= fin - ini;
	if(aBorrar > 00) then begin
		for i:= fin to dimL do begin
			v[ini]:= v[i];
			ini:= ini+1;
		end;
		dimL:= dimL - aBorrar;
	end;
end;

var
	v:vector;
	dimL, inf, sup:integer;
begin
	randomize;
	dimL:= 0;
	cargarVector(v,dimL);
	imprimir(v,dimL);
	ordenar(v,dimL);
	imprimir(v,dimL);
	writeln('Ingrese valor inferior:');
	readln(inf);
	writeln('Ingrese valor superior:');
	readln(sup);
	eliminar(v,dimL,inf,sup);
	imprimir(v,dimL);
end.
