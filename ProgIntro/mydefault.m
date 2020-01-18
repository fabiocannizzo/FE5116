function z=mydefault(x,y)
    if (nargin<1)
		error('at least one argument is necessary');
	elseif (nargin==1)
	  	   z = x+2;
	else 
	       z = x+y;
	endif   
endfunction