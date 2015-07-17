## @americanBinomTest@ plots the value in the binomial tree of the american put option option in Black-Scholes model against 
## the value of the same put, european style, computed analytically
function americanBinomTest( spot, strike, rf, vol, T, N )
	
	yield = 0.0;
	for i= 1:N
		[ d, u, p ] = parametersBinomGBMEqProb( rf, 0.0, vol, T, i );
		binom1(i) = americanPutBinomialM( d, u, p, T, i, rf, spot, strike );
		[ d, u, p ] = parametersBinomGBMCRR( rf, 0.0, vol, T, i );
		binom2(i) = americanPutBinomialM( d, u, p, T, i, rf, spot, strike );
	endfor
	analyticBlack = ones(N) * ( exp( -rf * T ) * black( spot * exp( ( rf - yield ) * T ), strike, vol, T, false ) );

	plot( [1:N], [ binom1 - binom2 ] );
	##plot( [1:N], [ analyticBlack; binom2 ] );
	
	 
endfunction
