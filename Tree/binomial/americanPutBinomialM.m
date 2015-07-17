function val = americanPutBinomialM( d, u, p, T, N, rf, spot, strike )
	 
	ratioUD = u / d;
	df = exp( -rf * T / N );
	q = 1.0 - p;
	
	v = zeros( N + 1 );
	
	lastLowest = spot * d ^ N;
	prices = lastLowest * ((ratioUD * ones( N + 1, 1 )) .^ ([ 0 : N ]'));
	strikes = strike * ones( N + 1, 1 );
		
	v = putPayoff( prices, strikes );
	
	for tS = N:-1:1
		prices = prices( 1:tS ) ./ d;
		v = max( putPayoff( prices, strikes( 1:tS ) ), df .* ( p .* v( 2:tS+1 ) + q .* v( 1:tS ) ) );		
	endfor
	
	val = v( 1 );

endfunction
