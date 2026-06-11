function PlayAndPause(x, Fs, name, phaseFolder)

    %============Save sound============
    fileName = ['output_', name,'.wav'];
    filePath = fullfile(phaseFolder, fileName);
    audiowrite(filePath, x, Fs);

    %============Play sound============
    disp(['Playing ', name, ' sound...']);
    sound(x, Fs);
    duration = length(x) / Fs;
    pause(duration + 1);

end