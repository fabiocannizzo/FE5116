function r = preorder(m)
	 assert(size(m,1) >=1, 'tree must contain at least one node');
     assert(size(m,2) >=2, 'tree must have two columns');
     r = inner_preorder(m, 1, []);
end

function r = inner_preorder(m, node, r)
    if (node ~= 0)
	    r = [r, node];

	    leftnode = m(node,1);
	    rightnode = m(node,2);
	
		r = inner_preorder(m, leftnode, r);
		r = inner_preorder(m, rightnode, r);
    end
end


