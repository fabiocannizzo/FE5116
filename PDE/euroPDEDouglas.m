% Black Scholes pde pricer using S as the state variable
% Compute the price of a European option with generic 'payoff' function
% Use Diricheliet boundary condition
function pv = euroPDEDouglas(spot, T, r, y, sigma, payoff, nT, nS, w)

  % compute constants
  mu = r - y;
  sig2 = sigma * sigma;
  logdrift = (mu - 0.5 * sig2) * T;

  % set the range of S to be 5 standard deviation of S at expiry
  range = 5 * sigma * sqrt(T);
  logfwd = log(spot)+logdrift;
  maxS = exp(logfwd + range);
  minS = exp(logfwd - range);

  % equally spaced grid in T and S dimensions
  k = T / (nT - 1);
  h = (maxS-minS) / (nS-1);
  sgrid = minS + h * [0:nS-1]';

  % set up the matrix z
  z = zeros(nS, nS);
  for i = 2:nS-1
	z(i, i-1) = - (mu - sig2 * sgrid(i) / h) * k * sgrid(i) / (2 * h); % Ai
	z(i, i) = - k * sig2 * sgrid(i) * sgrid(i) / (h * h) - k * r; % Bi
	z(i, i+1) = (mu + sigma * sigma * sgrid(i) / h) * k * sgrid(i) / (2 * h);  % Ci
  end

  % note that the first and last rows are identitites
  % after the result must be overriden with the
  % Diricheliet condition
  m1 = eye(nS) - (1-w) * z;

  % implicit scheme
  [l u p] = lu(m1);  % lu factorization: l u = p m1

  % hints about matrix structure used by linsolve
  l_hint.LT = true; % l is solwer triangular
  u_hint.UT = true; % u is upper triangular

  m2 = eye(nS) + w*z;

   % initial value problem
  ps = payoff(sgrid);
  
  for i = 1:nT-1
  % explicit scheme step
	ps = m2 * ps;

    % forward discount factor
    fdf = exp(-r * (T - k * i) );
    
	% augment ps vector with Diricheliet boundary condition
	ps(1) = payoff(minS) * fdf;
	ps(nS) = payoff(maxS) * fdf;

	% solve system using l, u and p matrices
	% we use linsolve so that we can hint to the solver that the
	% matrices are triangular, does avoiding unnecessary checks
	% (see linsolve documentation)
	b = p * ps; % permute right hand side vector
	z = linsolve(l, b, l_hint);    % first step of LU solution
	ps = linsolve(u, z, u_hint);   % second step of LU solution
  end

  
  plot(sgrid,ps, sgrid, blk(sgrid, spot*exp((r-y)*T), T, r, y, sigma));
  pv = interp1( sgrid, ps, spot, 'linear');
end

function y=blk(s, k, T, r, y, sigma, payoff)
    fwd = s .* exp((r-y)*T);
    sdev = sigma*sqrt(T);
    d1=log(fwd/k)/sdev+0.5*sdev;
    d2=d1-sdev;
    nd1=normcdf(d1);
    nd2=normcdf(d2);
    y=(fwd.*nd1-k*nd2)*exp(-r*T);
end