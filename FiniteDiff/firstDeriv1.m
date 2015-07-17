## firstDeriv1
##
## Author: Fabio Cannizzo
##
## firstDeriv2 (f, fp, x, hMin, hMax, which )
##
## Numerically evaluate the derivative of the function handle f using 
## right differences with an increment of size ranging from hMin 
## to hMax.
## Compare the value with the analytical one computed via the function handle fp 
## and plot the errors in logarithmc scale.

function firstDeriv1 ( f, fp, fn, x, hMin, hMax )
    y  = f(x);
    hs = exp( log(hMin):(log(hMax)-log(hMin))/500:log(hMax) );
    xp = x+hs; hss = xp-x;

    rx = (f(xp)-y)./hss;                     ## right estimator
    yp = fp(x) * ones(1, length(hs));  # analytical value (turned into a vector)
    
    loglog( hs, abs(rx-yp) )
    xlabel("h")
    ylabel("error")
    title(["Error for derivative of ", fn, " in x=", num2str(x) ])

endfunction

