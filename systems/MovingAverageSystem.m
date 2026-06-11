function y=MovingAverageSystem(x, M)

       %============FINDING THE RANGE============  
       Ly = M;

       %============IMPULSE RESPONSE============
       h_ma = (1/M) * ones(1,Ly);
       
       %============CONVOLUTION============
       y = conv(x,h_ma);

end