function x = quadroot(a, b, c)
   delta = b^2 - 4*a*c;

   assert( delta>=0, ['Delta is negative: ', num2str(delta) ] );
   %if delta<0
   %	  error(['Delta is negative: ', num2str(delta) ]);
   %end
   sdelta = sqrt(delta);
   twoa = 2*a;
   x1 = (-b + sdelta)/twoa;
   x2 = (-b - sdelta)/twoa;
   x=[x1,x2];

end
