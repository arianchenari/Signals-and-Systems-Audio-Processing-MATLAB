function y=ScaledSystem(x, a)

    %==============FINDING THE RANGES==============
    Lx = length(x);
    Ly = floor(Lx/a);
    
    %============ALLOCATION STORAGE============
    y=zeros(1,Ly);

    if(a > 0)
    
        %==============Interpolation==============
        if(floor(a) == 0) % 0 < a < 1 

            for n=1:Ly
                if (1/a <= n && mod(n,1/a) == 0)
                    y(n) = x(a*n);
                end
            end
        %================Decimation================
        else % a > 1

           for n=1:Ly

                if(~isinteger(a*n))
                    y(n) = x(a*n);
                else
                    y(n) = 0;
                end
           end

        end

        y=y';
        
    else
        disp('The factor should be positive');
    end

end