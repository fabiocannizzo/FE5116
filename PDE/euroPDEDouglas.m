% BS pde pricer with S the state variable 
function pv = euroPDEDouglas(spot, expiry, r, y, sigma, payoff, nT, nS, w)
  
  % compute constants
  mu = r - y;
  sig2 = sigma * sigma;
  drift = (mu - 0.5 * sig2) * expiry;
  
  % set the range of S to be 5 standard deviation of S at expiry 
  range = 5 * sigma * sqrt(expiry);
  maxS = spot * exp(drift + range);
  minS = spot * exp(drift - range);
  
  % equally spaced T and S dimensions 
  k = expiry / nT;
  h = (maxS-minS) / (nS-1);
  sgrid = minS + h * [0:nS-1]';
  
  % initial value 
  ps = payoff(sgrid);
  
  % set up the matrix z 
  z = zeros(nS, nS); 
  for i = [2:nS-1] 
    z(i, i-1) = - (mu - sig2 * sgrid(i) / h) * k * sgrid(i) / (2 * h); % Ai 
    z(i, i) = - k * sig2 * sgrid(i) * sgrid(i) / (h * h) - k * r; % Bi 
    z(i, i+1) = (mu + sigma * sigma * sgrid(i) / h) * k * sgrid(i) / (2 * h);  % Ci 
  endfor 
  m1 = eye(nS) - (1-w) * z; 
  % Dirichlet boundary condition 
  m1(1, 1) = 1; 
  m1(nS, nS) = 1; 
  % implicit scheme 
  [l u p] = lu(m1);  % lu factorization: l u = p m1
  
  m2 = eye(nS) + w*z;
  
  for i = [1:nT-1] 
    % explicit scheme 
    ps = (m2 * ps);
    % Diricheliet boundary condition 
    ps(1) = payoff(minS); 
    ps(nS) = payoff(maxS); 
    ps = u \ (l \ (p * ps));  % solve system using l u and p matrices
    %ps = (m * ps);
  endfor 
  pv = interp1( sgrid, ps, spot, "linear"); 
endfunction 