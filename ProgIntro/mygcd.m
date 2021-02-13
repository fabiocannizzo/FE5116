function c = mygcd(x, y)
if x == 0 && y == 0
    msg = 'Both x and y are 0';
    error(msg)
else 
    if y > x 
       temp = y;
       x = y;
       y = temp;
%% question is bugged i cannot read
  