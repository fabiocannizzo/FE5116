function c=matprod(a,b)
	m = rows(a);
	k = columns(a);
	n = columns(b);
	
	if ( k != rows(b) )
		disp( "Incompatible matrix dimension:" );
		error( ["(" num2str(m) "," num2str(k) ") x (" num2str(rows(b)) "," num2str(n) ")"   ] );
	endif
	
	c = zeros(m,n);
	
	for i=1:m,
		for j=1:n,
			for t=1:k
				c(i,j) += a(i,t) * b(t,j);
			endfor
		endfor
	endfor
	
endfunction