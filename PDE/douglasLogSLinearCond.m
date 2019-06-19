% BS pde pricer with S the state variable
function [pv, sgrid, vgrid] = douglasLogSLinearCond(spot, expiry, r, y, sigma, payoff, nT, nS, w)

  % compute constants
  mu = r - y;
  sig2 = sigma * sigma;
  drift = (mu - 0.5 * sig2) * expiry;

  % set the range of S to be 5 standard deviation of S at expiry
  range = 5 * sigma * sqrt(expiry);
  maxX = log(spot) + drift + range;
  minX = log(spot) + drift - range;

  % equally spaced T and S dimensions
  k = expiry / (nT - 1);
  h = (maxX-minX) / (nS-1);
  xgrid = minX + h * [0:nS-1]';

  s = @(x)(exp(x));

  sgrid = s(xgrid);

  % initial value
  exerciseValue = payoff(sgrid);


  % set up the matrix z
  z = zeros(nS, nS);
  row = [ -k * ((mu - sig2 / 2) / h / 2) + k * sig2 / (2 * h * h)
          -k * r - k * sig2 / h / h
          k * (mu - sig2 / 2) / (2 * h) + k * sig2 / 2 / h / h
        ]';
  for i = [2:nS-1]
    z(i, i-1:i+1) = row;
  endfor

  m1 = eye(nS) - (1-w) * z;

  % augment coefficient matrix with linear boundary condition
  m1(1, 1) = 1/h/h + 1/2/h;
  m1(1, 2) = -2/h/h;
  m1(1, 3) = 1/h/h - 1/2/h;

  m1(nS, nS-2) = 1/h/h + 1/2/h;
  m1(nS, nS-1) = -2/h/h;
  m1(nS, nS) = 1/h/h - 1/2/h;

  % implicit scheme
  [l u p] = lu(m1);  % lu factorization: l u = p m1

  % hints about matrixt structure used by linsolve
  l_hint.LT = true; % l is solwer triangular
  u_hint.UT = true; % u is upper triangular

  m2 = eye(nS) + w * z;

  ps = exerciseValue;

  if (nargout == 3)
      vgrid = zeros(nS, nT);
      vgrid(:,nT) = exerciseValue;
  endif

  for i = [1:nT-1]
  % explicit scheme step
    ps = m2 * ps;

    % augment ps vector with Diricheliet boundary condition
    ps(1) = 0;
    ps(nS) = 0;

    % solve system using l, u and p matrices
    % we use linsolve so that we can hint to the solver that the
    % matrices are triangular, does avoiding unnecessary checks
    % (see linsolve documentation)
    b = p * ps; % permute right hand side vector
    z = linsolve(l, b, l_hint);    % first step of LU solution
    ps = linsolve(u, z, u_hint);   % second step of LU solution

    % check for American exercise
    ps = max(ps, exerciseValue);

    if (nargout == 3)
        vgrid(:, nT - i) = ps;
    endif

  endfor

  pv = interp1( sgrid, ps, spot, "linear");
endfunction
