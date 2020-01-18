## loops( )
## Demo loops with matrix multiplication of  a * transpose( a ) 
function d= loops( )
	
	a = [[1,2,3];[4,5,6]];
	b = a'; ## take the transpose
	[r, c] = size( a );
	d = zeros( r, r );
	for i = 1:r # i takes values 1 to r by steps of 1 
		for j = 1:r
			for k= 1:c
				d( i, j ) += a( i, k ) * b( k, j );
			endfor
		endfor
	endfor
	
endfunction