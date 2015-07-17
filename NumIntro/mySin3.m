##      mySin3( x ) 
## Approximation of Sin( x ) on [-pi,pi] by taylor expansion using
## adaptative number of terms and maximum possible precision
## x (double) 
function sinx = mySin3( x )

	x2 = x * x;
	aux = x;
	sinx = x;
	n = 1;
	
	do 
		newsinx = sinx;
		n += 2;
		aux *=  (-x2) / ( n - 1 ) / n; ## term of order n
		sinx += aux; ## addition of the term to the series
	until newsinx == sinx ## stop when term computed is less than machine epsilon

endfunction
