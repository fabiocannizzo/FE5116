
## @europeanBinomTest@ plots the analytic value of the call option in Black-Scholes model against 
## the value of the same call computed using the binomial tree
function europeanBinomTest( spot, strike, rf, yield, vol, T, N )
	
	for i= 1:N
		[ d, u, p ] = parametersBinomGBMEqProb( rf, yield, vol, T, i );
		binom(i) = europeanBinomialCall( d, u, p, T, i, rf, spot, strike );
	endfor
	analytic = ones(N) * ( exp( -rf * T ) * black( spot * exp( ( rf - yield ) * T ), strike, vol, T, true ) );
	plot( [1:N], [ analytic; binom ] );
	 
endfunction







