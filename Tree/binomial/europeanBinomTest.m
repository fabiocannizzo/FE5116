
## @europeanBinomTest@ plots the analytic value of the call option in Black-Scholes model against 
## the value of the same call computed using the binomial tree
function europeanBinomTest( spot, strike, rf, yield, vol, T, N )

	for i= 1:N
		[ d, u, q ] = parametersBinomGBMEqProb( rf, yield, vol, T, i );
		payoff=@(S) callPayoff( S, strike );
		binom(i) = europeanBinomialPricer( d, u, q, T, i, rf, spot, payoff );
	endfor
	fwd = spot * exp( ( rf - yield ) * T );
	discountFactor = exp(-rf * T);
	analytic = discountFactor * black(fwd, strike, vol, T, true);
	plot( [1:N], [ ones(N)*analytic; binom ] );
	 
endfunction







