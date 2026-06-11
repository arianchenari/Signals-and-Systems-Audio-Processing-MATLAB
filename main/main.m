clear;
clc;
close all;

basePath=pwd; % Get current dir(project folder)

%Include Folders
addpath(fullfile(basePath, 'systems'));
addpath(fullfile(basePath, 'utils'));

inputFile = fullfile(basePath, 'my_voice'); % The recorded voice

disp('======================PHASE 1======================');
MakeFolderPhase(basePath, 1); 
disp('Running Phase 1...');
[x, Fs] = audioread([inputFile, '.m4a']);
if size(x, 2) == 2 % Convert streo to mono
    x = mean(x, 2);
end

disp('======================PHASE 2======================');
phaseFolder = MakeFolderPhase(basePath, 2);
y_echo = EchoSystem(x, Fs, 0.8, 0.6); % Signal, Frequency, Alpha, Time delay
PlayAndPause(x, Fs, 'orginal', phaseFolder);
PlayAndPause(y_echo, Fs, 'echo', phaseFolder);

figure;

mx=length(x) / 2; % Calculating length
start=mx;
stop=mx+69; % 70 samples
n=start:stop;

subplot(2,1,1); % Original sound
stem(n, x(start:stop));
title('Original');
xlabel('n');
ylabel('x');

subplot(2,1,2); % Echo sound
stem(n, y_echo(start:stop));
title('Echo');
xlabel('n');
ylabel('Y-echo');

figName = fullfile(phaseFolder, 'Figure2.png');
saveas(gcf, figName);

disp('======================PHASE 3======================');
phaseFolder = MakeFolderPhase(basePath, 3);
y_scaled=ScaledSystem(x, 2);
PlayAndPause(y_scaled, Fs, 'scaled(by 2)', phaseFolder);
y_ma=MovingAverageSystem(x, 15);
PlayAndPause(y_ma, Fs, 'averagin(by 15)', phaseFolder);
y_diff=FirstDifferenceSystem(x);
PlayAndPause(y_diff, Fs, 'difference', phaseFolder);

figure;

start=floor(length(y_scaled) / 2);
stop=start+19;
n=start:stop;

subplot(2,2,[1 2]); % Scaled sound
stem(n, y_scaled(start:stop));
title('Scaled');
xlabel('n');
ylabel('Y-scaled');

subplot(2,2,3); % Averaging sound
stem(n, y_ma(start:stop));
title('Averaging');
xlabel('n');
ylabel('Y-average');

subplot(2,2,4); % Difference sound
stem(n, y_diff(start:stop));
title('Difference');
xlabel('n');
ylabel('Y-difference');

figName = fullfile(phaseFolder, 'Figure3.png');
saveas(gcf, figName);

disp('======================PHASE 4======================');
phaseFolder = MakeFolderPhase(basePath, 4);
[y_e, y_o, y_s, m] = EvenOddDecomposition(x); % [Even, Odd, Symmetry, Midle] of signal
y_rec=(y_e+y_o);
err = max(abs(x-y_rec));
disp(['Error=', num2str(err)]);
PlayAndPause(y_e, Fs, 'even', phaseFolder);
PlayAndPause(y_o, Fs, 'odd', phaseFolder);
PlayAndPause(y_rec, Fs, 'reconstruct', phaseFolder);

figure;

start=m-199;
stop=m+199;
n=start:stop; % 400 samples

subplot(2,2,1);
plot(n, x(start:stop)); % Original sound
hold on;
plot(n, y_s(start:stop)); % Symmteric sound
legend('Orginal', 'Symmetric', 'Location', 'northeastoutside');
xline(m, 'HandleVisibility', 'off');
yline(0, 'HandleVisibility', 'off');
grid on;
title('Original & Symmetric');
xlabel('n');
ylabel('x');

subplot(2,2,2); % Reconstruct sound
plot(n, y_rec(start:stop));
hold on;
xline(m);
yline(0);
grid on;
title('Recontsruct');
xlabel('n');
ylabel('Y-cuntruct');

subplot(2,2,3); % Even sound
plot(n, y_e(start:stop));
hold on;
xline(m);
yline(0);
grid on;
title('Even');
xlabel('n');
ylabel('Y-even');

subplot(2,2,4); % Odd sound
plot(n, y_o(start:stop));
hold on;
xline(m);
yline(0);
grid on;
title('Odd');
xlabel('n');
ylabel('Y-odd');

figName = fullfile(phaseFolder, 'Figure4.png');
saveas(gcf, figName);