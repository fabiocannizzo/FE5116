## @americanTrinomTest@ plots the value in the trinomial tree of the american put option option in Black-Scholes model against 
## the value of the same put, on a binomial tree
function americanTrinomTest( spot, strike, rf, vol, T, N )
	
	yield = 0.0;
	start = 100;
	arr = [start:start+N];
	for i= arr
		[ d, m, u, pu, pm ] = parametersTrinomGBM( rf, 0.0, vol, T, i );
		trinom1(i-start+1) = americanPutTrinomialM( u, m, d, pm, pu, i, rf, T, spot, strike );
		[ d, u, p ] = parametersBinomGBMCRR( rf, 0.0, vol, T, i );
		binom1(i-start+1) = americanPutBinomialM( d, u, p, T, i, rf, spot, strike );
	endfor
	analyticBlack = ones(N+1,1) * ( exp( -rf * T ) * black( spot * exp( ( rf - yield ) * T ), strike, vol, T, false ) );
	trinom1
	binom1
	analyticBlack
	plot( arr, [ trinom1; binom1; analyticBlack' ] );
	 
endfunction
