## arguments( x, y, z )
## Demo input/output arguments handling.
function [u, v, w]= arguments( x, y, z )
	
	printf( "The number of input arguments is : %d\n", nargin );
	printf( "The number of output arguments requested is : %d\n", nargout ); 
	
	
	if ( nargin == 0 )
		error( "Need at least one argument" );
	endif
	if ( nargin == 1 )
		u = x;
		if ( nargout > 1 )
			error( "One argument is returned only !" );
		endif
	endif
	if ( nargin == 2 )
		u = x;
		v = y;
		if ( nargout > 2 )
			error( "Two arguments are returned only !" );
		endif
	endif 
	if ( nargin == 3 )
		u = x;
		v = y;
		w = z;
	endif

endfunction