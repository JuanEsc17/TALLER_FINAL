program ejercicio3;
type
	codGeneros = 1..8;
	
	pelicula = record
		codPeli: integer;
		genero: codGeneros;
		promedio: real;
	end;
	
	lista = ^nodo;
	nodo = record
		p:pelicula;
		sig:lista;
	end;
	
	vector = array[codGeneros] of lista;
	
procedure leerPelicula(var p:pelicula);
begin
	writeln('-/-/-/-/-/-/-/-/-/-/-/-/-/-/');
	writeln('Ingrese codigo de pelicula: ');
	readln(p.codPeli);
	if (p.codPeli <> -1) then begin
		writeln('Ingrese genero: ');
		readln(p.genero);
		writeln('Ingrese puntaje promedio: ');
		
end;
