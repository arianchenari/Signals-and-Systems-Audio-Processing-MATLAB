function y = EchoSystem(x, Fs, a, t_d)

        %============INITIAL VALUES============
        % a : attentuation factor
        % t_d : delay time
        N = floor(t_d * Fs); % Samples base on delay and frequency
        
        %============ALLOCATION STORAGE============
        h_echo = zeros(N+1, 1); % Made matris 1*N+1(start from 1)

        %============IMPULSE RESPONSE============
        h_echo(1) = 1;
        h_echo(end) = a;

        %============CONVOLUTION============
        y = Convolution(x, h_echo);

end