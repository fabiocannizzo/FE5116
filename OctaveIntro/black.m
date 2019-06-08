% Implements the Black pricing formula for a call option
% F: forward price for maturity T
% K: strike
% T: time to maturity
% r: risk free rate, continusoly compounded
% vol: volatility
function price = black (F, K, T, r, vol)
   B = exp(-r * T);
   stdev = vol * sqrt(T);
   d1 = log(F/K) / stdev + 0.5 * stdev;
   d2 = d1 - stdev;
   nd1 = cnorm(d1);
   nd2 = cnorm(d2);
   price = B * ( F * nd1 - K * nd2 );
endfunction

% instead of this function, we could install the package nan and use normcdf
function y=cnorm(x)
  y = 0.5 * (1 + erf(x / sqrt(2)));
endfunction
