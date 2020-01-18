function preorder_demo()
   % every row contains: value left right
   % 0 means no child
   % tree root in the first row 
   tree = [
        1 2 3
        2 4 0
        3 5 6
        4 0 0
        5 0 0
        6 0 7
        7 0 0
      ];

    % visit in preorder
    preorder(tree)
endfunction
