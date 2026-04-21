program final;
type
	pedido = record
		numRep: integer;
		direcRetiro: String;
		direcEntrega: String;
		monto: real;
	end;
	
	repartidor = record
		numRep: integer;
		cantPedidos: integer;
		montoTotal: real;
	end;
	
	arbol = ^nodo;
	nodo = record
		r:repartidor;
		hI: arbol;
		hD: arbol;
	end;
	
procedure leerPedido(var p:pedido);
begin
	writeln('Ingrese direccion de entrega');
	readln(p.direcEntrega);
	if (p.direcEntrega <> 'ZZZ') then begin
		writeln('Ingrese numero de repartidor');
		readln(p.numRep);
		writeln('Ingrese direccion de retiro');
		readln(p.direcRetiro);
		writeln('Ingrese monto');
		readln(p.monto);
	end;
end;

procedure actualizarArbol(var a:arbol; r:integer; m:real);
begin
	if (a <> nil) then begin
		if (a^.r.numRep > r) then
			actualizarArbol(a^.hI, r, m)
		else
			if (a^.r.numRep < r) then
				actualizarArbol(a^.hD, r, m)
			else
				begin
					a^.r.cantPedidos:= a^.r.cantPedidos + 1;
					a^.r.montoTotal:= a^.r.montoTotal + m;
				end;
	end
	else begin
		new(a);
		a^.hI:= nil;
		a^.hD:= nil;
		a^.r.cantPedidos:= 1;
		a^.r.montoTotal:= m;
		a^.r.numRep:= r;
	end;
end;

procedure moduloA(var a:arbol);
var
	p:pedido;
begin
	leerPedido(p);
	while(p.direcEntrega <> 'ZZZ') do begin
		actualizarArbol(a,p.numRep,p.monto);
		leerPedido(p);
	end;
end;

function contarEntreValores(a:arbol; valor1,valor2:real): integer;
begin
	if (a = nil) then
		contarEntreValores:= 0
	else begin
		if (a^.r.montoTotal > valor1) and (a^.r.montoTotal < valor2) then
			contarEntreValores:= 1 + contarEntreValores(a^.hI, valor1, valor2) + contarEntreValores(a^.hD, valor1, valor2)
		else
			contarEntreValores:= 0 + contarEntreValores(a^.hI, valor1, valor2) + contarEntreValores(a^.hD, valor1, valor2);
	end;
end;

procedure moduloB(a:arbol; var cant:integer);
var
	valor1, valor2:real;
begin
	writeln('Ingrese valor 1: ');
	readln(valor1);
	writeln('Ingrese valor 2: ');
	readln(valor2);
	cant:= contarEntreValores(a,valor1,valor2);
end;

procedure imprimirRepartidor(r:repartidor);
begin
	writeln('Numero de repartidor: ', r.numRep);
	writeln('Cantidad total de pedidos: ', r.cantPedidos);
	writeln('Monto total recaudado: ', r.montoTotal);
end;

procedure imprimirReps(a:arbol; v1,v2:integer);
begin
	if (a <> nil) then begin
		if (a^.r.numRep > v1) then
			imprimirReps(a^.hI,v1,v2);
		if (a^.r.numRep > v1) and (a^.r.numRep < v2) then
			imprimirRepartidor(a^.r);
		if (a^.r.numRep < v2) then
			imprimirReps(a^.hD, v1, v2);
	end;
end;

procedure moduloC(a:arbol);
var
	v1,v2:integer;
begin
	writeln('Ingrese valor 1: ');
	readln(v1);
	writeln('Ingrese valor 2: ');
	readln(v2);
	imprimirReps(a,v1,v2);
end;

var
	a:arbol;
	c:integer;
begin
	a:= nil;
	moduloA(a);
	moduloB(a, c);
	writeln(c);
	moduloC(a);
end.
