function I2 = filter_signal(I2, SF, filterType, edgeFrequencies)
% function I2 = filter_signal(I2, SF, filterType, edgeFrequencies)
%
% temporal filtering
%
%%
if strcmp(filterType,'ideal')
    addpath('/Volumes/Local/Matlab/REST_V1.8_130615/')
    fprintf('Temporal filtering (ideal filter)...')
    tic;
    %----------------------------------
    % IMPORTANT: Enter correct RT here!
    RT=1/SF;
    %----------------------------------
    CUTNUMBER = 3;
    segmentL = ceil(size(I2,2) / CUTNUMBER);
    for iCut=1:CUTNUMBER
        if iCut~=CUTNUMBER
            idxSegment = (iCut-1)*segmentL+1 : iCut*segmentL;
        else
            idxSegment = (iCut-1)*segmentL+1 : size(I2,2);
        end
        
        I2(:,idxSegment) = rest_IdealFilter(I2(:,idxSegment), RT, edgeFrequencies);
        
        fprintf('.');
    end
    %fprintf('\nDone ideal filter: ')
    toc
    
else
    fprintf('Temporal filtering (cheby1)...')
    tic
    Ny = SF/2;
    Wp = edgeFrequencies./Ny;
    if strcmp(filterType,'bandpass')
        [b,a] = cheby1(2,0.5,Wp);
    elseif strcmp(filterType,'highpass')
        [b,a] = cheby1(2,0.5,Wp,'high');
    elseif strcmp(filterType,'lowpass')
        [b,a] = cheby1(2,0.5,Wp,'low');
    end
    % figure;
    % freqz(b,a,512)
    %---
%     for i = 1:size(I2,2)
%         I2(:,i) = filtfilt(b,a,I2(:,i));
%     end
    I2 = filtfilt(b,a,I2);
    toc
end

end