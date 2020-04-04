function res = euroCallMC( rf, yield, vol, T, spot, strike, nSim )

	% generate gaussian random numbers
	% seed random number generator with an arbitrary seed
    % use Mersenne Twister
    rng(1347,'twister');
    % for efficiency generate all random number upfront
	rnds = randn( nSim, 1 );

	logStdDev = vol * sqrt( T );
	factor = spot * exp( ( (rf-yield) - 0.5 * vol * vol ) * T );
	k = strike / factor;

	price = 0; % loop accumulation variable
	for i = 1:nSim
		s = exp( logStdDev * rnds( i ) );
		payoff = max( s - k, 0.0 );
		price = price + payoff;
	end

	res = exp( -rf * T ) * factor * price / nSim;
