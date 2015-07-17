function [d, m, u, p, oneThird] = parametersTrinomGBM( rf, yield, vol, T, N )
	
	[x1, x2] = parametersGBM( rf, yield, vol, T, N );
	oneThird = 1.0 / 3.0;
	x2p = x2 + oneThird;
	x1m = x1 - oneThird;
	d = ( x2p - sqrt( x2p * x2p - 4.0 * x1m * x1m ) ) / ( 2.0 * x1m );
	u = 1.0 / d;
	p = ( x1m - 2.0 * d / 3.0 ) / ( u - d );
	m = 1.0;

endfunction
