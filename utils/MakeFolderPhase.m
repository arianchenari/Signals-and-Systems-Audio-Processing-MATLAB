function phaseFolder=MakeFolderPhase(bp, phaseNumber)

    phaseFolder=fullfile(bp, ['PHASE_' num2str(phaseNumber)]); % Naming nad Pathing folder

    if ~exist(phaseFolder, 'dir') % Check existing folder
       mkdir(phaseFolder);
    end
end