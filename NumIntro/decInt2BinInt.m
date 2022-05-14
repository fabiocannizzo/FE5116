% decInt2BinInt.m
%
% Author: Fabio Cannizzo
%
% y = dec2bin (x)
%

function m=decInt2BinInt( x, nbits )
   % Note the use of the function sprintf to construct the error message
   assert(x>=0, sprintf('n must be positive, but you entered: %d\n', x) );
   assert(x == uint64(x), sprintf('n must be integer, but you entered: %d\n', x) );

   m=zeros(1,nbits);
   p = 1;
   for i=1:nbits
	  t = p*2;
	  if mod(x,t) ~= 0
		 x=x-p;
		 m(nbits+1-i)=1;
	  end
	  p=t;
   end
   
   m = char(m + '0');
   
end


