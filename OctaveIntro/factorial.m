function y=factorial(n)
   assert(n>=0, ["n must be positive, but you entered: ", num2str(n)] );
   assert(n == uint64(n), "n must be integer" )
   y = innerfactorial(n);
endfunction


function y=innerfactorial(n)
   if (n==0)
      y=1;
   else
      y=n*innerfactorial(n-1);
   end  
endfunction