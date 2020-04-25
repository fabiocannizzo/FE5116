function r = preorder(m)
	r = inner_preorder(m, 1, []);


function r = inner_preorder(m, row, v)
	r = [v, row];

	left = m(row,1);
	right = m(row,2);

	if (left ~= 0)
		r = inner_preorder(m, left, r);
	end

	if(right ~=0)
		r = inner_preorder(m, right, r);
	end

