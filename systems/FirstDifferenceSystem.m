function y=FirstDifferenceSystem(x)

    %============IMPULSE RESPONSE============
    h_diff = [1 -1];

    %============CONVOLUTION============
    y = conv(x, h_diff);

end