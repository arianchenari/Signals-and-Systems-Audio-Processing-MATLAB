function [e, o, y, t_o] = EvenOddDecomposition(x)
 
    Lx = length(x);
    t_o = round(Lx/2); % Time Origin = middle of length x
    y = zeros(1,Lx-1);
    
    % Compute y(n) = x(-n)
    for n=1:t_o
        y(n) = x(Lx-n+1);
        y(Lx-n+1) = x(n);
    end

    y=y';

    e = 0.5 * (x + y);
    o = 0.5 * (x - y);

end