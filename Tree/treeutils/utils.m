
function utils
	
	printf( "Computing... " );
	[a, b] = parametersGBM( 0.01, 0.01, 0.1, 1.2, 100 );
	printf( "parametersGBM : %f, %f\n", a, b ); 
	[a, b, c, d] = parametersTrinomGBM( 0.01, 0.01, 0.1, 1.2, 100 );
	printf( "parametersTrinomGBM : %f, %f, %f, %f\n", a, b, c, d );
	[ d, u, p ] = parametersBinomGBMCRR( 0.01, 0.01, 0.1, 1.2, 100 );
	printf( "parametersBinomCRR : %f, %f, %f\n", d, u, p );
	[a, b, c] = parametersBinomGBMEqProb( 0.01, 0.01, 0.1, 1.2, 1.3 );
	printf( "parametersBinomGBMEqProb:  %f, %f, %f\n", a, b, c);

endfunction











