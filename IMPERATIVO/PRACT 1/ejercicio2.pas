program ej2;
const
	dimF = 300;
type
	oficina = record
		codId: integer;
		DNI: integer;
		valor: real;
	end;
	
	vector = array[1..dimF] of oficina;

// a

procedure leerOficina(var o:oficina);
begin
	writeln('---------------------');
	writeln('Ingrese codigo de identificacion:');
	readln(o.codId);
	if(o.codId <> -1) then begin
		writeln('Ingrese DNI del propietario:');
		readln(o.DNI);
		writeln('Ingrese valor de expensas:');
		readln(o.valor);
	end;
end;

procedure cargarVector(var v:vector; var dimL:integer);
var o:oficina;
begin
	leerOficina(o);
	while(o.codId <> -1) and (dimL < dimF) do begin
		dimL:= dimL + 1;
		v[dimL]:= o;
		leerOficina(o);
	end;
end;

procedure imprimir(v:vector; dimL:integer);
var
	i:integer;
begin
	if (dimL <> 0) then begin
		for i :=1 to dimL do begin
			writeln('-------------------------');
			writeln('Codigo de idnetificacion: ', v[i].codId);
			writeln('DNI del propietario: ', v[i].DNI);
			writeln('Valor de expensas: ', v[i].valor);
		end;
	end else
		writeln('No hay informacion para imprimir');
end;

// b
procedure insercion(var v:vector; dimL:integer);
var
	i,j:integer; actual:oficina;
begin
	for i:= 2 to dimL do begin
		actual:= v[i];
		j:= i-1;
		while(j>0) and (v[i].codId > actual.codId) do begin
			v[j+1]:= v[j];
			j:=j - 1;
		end;
		v[j+1]:=actual;
	end;
end;

// c

procedure seleccion(var v:vector; dimL:integer);
var
	i, j, pos:integer; item:oficina;
begin
	for i:= 1 to dimL - 1 do begin 
		pos:= i;
		for j:= i+1 to dimL do
			if v[j].codId < v[pos].codId then 
				pos:=j;
		item:= v[pos];
		v[pos]:= v[i];
		v[i]:= item;
	end;
end;

var
	v:vector;
	dimL:integer;
begin
	dimL:=0;
	cargarVector(v,dimL);
	imprimir(v,dimL);
	writeln('INSERCIOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOON');
	insercion(v,dimL); // no se por que este no ordena
	imprimir(v,dimL);
	writeln('SELECCIOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOON');
	seleccion(v,dimL);
	imprimir(v,dimL);
end.
