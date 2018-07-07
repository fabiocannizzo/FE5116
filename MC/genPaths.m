function [paths] = genPaths(mu, vol, S0, T, nT, nsim)
  
    dt = T / nT;
    
    drift=(mu-0.5*vol^2)*dt;
    diff = vol*sqrt(dt);
    
    paths = zeros(nT + 1, nsim);
    paths(1,:) = S0;
    
    for t=1:nT
        paths(t+1, :) = paths(t, :) .* exp( drift + diff * randn(1, nsim) );
    endfor
    
    plot(paths(:, 1:min(100, nsim)));
    
    display( ['expectation: ', num2str(mean(paths(nT+1,:))) ] );
    display( ['expectation - theory: ', num2str(S0*exp(mu*T)) ] );
    
    display( ['log-variance: ', num2str(var(log(paths(nT+1,:)))) ] );
    display( ['log-variance - theory: ', num2str(vol^2*T) ] );
   
endfunction