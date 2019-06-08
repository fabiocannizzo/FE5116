function hanoi_demo(n, from, to, via)
    % compute moves
    moves = hanoi(n, from, to, via);
    
    % format and display results
    nMoves = rows(moves);
    
    printf("%10s%10s%10s%10s\n", "Move No.", "Disc No.", "From", "To");
    for i=1:nMoves
        printf("%10s%10s%10s%10s\n", num2str(i), num2str(moves(i,1)), num2str(moves(i,3)), num2str(moves(i,3)));
    endfor
endfunction
