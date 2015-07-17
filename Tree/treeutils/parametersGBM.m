
function [ localMean, localVar ] = parametersGBM( rf, yield, vol, T, N )
	
	ret = exp( ( rf - yield ) * T );
	var = exp( vol * vol * T );
	localMean = ret ^ ( 1 / N );
	localVar = ( ret * ret * var ) ^ ( 1 / N );

endfunction
