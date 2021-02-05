% BS pde pricer with S the state variable
% price of a European option with generic 'payoff' function
% use Diricheliet boundary condition
function pv = euroPDEDouglas(spot, T, r, y, sigma, payoff, nT, nS, w)

  % compute constants
  mu = r - y;
  sig2 = sigma * sigma;
  logdrift = (mu - 0.5 * sig2) * T;

  % set the range of S to be 5 standard deviation of S at expiry
  range = 5 * sigma * sqrt(T);
  logfwd = log(spot)+logdrift
  maxS = exp(logfwd + range);
  minS = exp(logfwd - range);

  % equally spaced T and S dimensions
  k = T / (nT - 1);
  h = (maxS-minS) / (nS-1);
  sgrid = minS + h * [0:nS-1]';

  % set up the matrix z
  z = zeros(nS, nS);
  for i = [2:nS-1]
	z(i, i-1) = - (mu - sig2 * sgrid(i) / h) * k * sgrid(i) / (2 * h); % Ai
	z(i, i) = - k * sig2 * sgrid(i) * sgrid(i) / (h * h) - k * r; % Bi
	z(i, i+1) = (mu + sigma * sigma * sgrid(i) / h) * k * sgrid(i) / (2 * h);  % Ci
  end

  m1 = eye(nS) - (1-w) * z;

  % augment coefficient matrix with Dirichlet boundary conditions
  m1(1, 1) = 1;
  m1(nS, nS) = 1;

  % implicit scheme
  [l u p] = lu(m1);  % lu factorization: l u = p m1

  % hints about matrixt structure used by linsolve
  l_hint.LT = true; % l is solwer triangular
  u_hint.UT = true; % u is upper triangular

  m2 = eye(nS) + w*z;

   % initial value problem
  ps = payoff(sgrid);
  
  for i = [1:nT-1]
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

  pv = interp1( sgrid, ps, spot, 'linear');
end
