function r = preorder(m)
    r = inner_preorder(m, 1, []);
endfunction

function r = inner_preorder(m, row, v)
    r = [v, m(row,1)];
    
    left = m(row,2);
    right = m(row,3);

    if (left != 0)    
        r = inner_preorder(m, left, r);
    endif

    if(right !=0)
        r = inner_preorder(m, right, r);
    endif 
endfunction
