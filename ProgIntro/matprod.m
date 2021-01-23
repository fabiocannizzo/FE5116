function c=matprod(a,b)
	[m, k] = size(a);
	[k2,n] = size(b);

	if ( k ~= k2 )
		disp( 'Incompatible matrix dimension:' );
		error( ['(' num2str(m) ',' num2str(k) ') x (' num2str(k2) ',' num2str(n) ')'   ] );
	end

	c = zeros(m,n);

	for i=1:m,
		for j=1:n,
			for t=1:k
				c(i,j) = c(i,j) + a(i,t) * b(t,j);
			end
		end
	end
end
