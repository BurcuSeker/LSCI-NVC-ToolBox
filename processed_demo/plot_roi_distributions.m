% Demonstration using deposited processed values; independent of raw reader.
% Run from any directory. No inferential tests are performed.
root = fileparts(fileparts(mfilename('fullpath')));
T = readtable(fullfile(root,'example_data','roi_measurements.csv'));
fields = {'roi_row3col2','roi_row3col5','roi_row4col5','roi_max_response'};
labels = {'ROI row 3, column 2','ROI row 3, column 5','ROI row 4, column 5','Exported maximum response'};
figure('Color','w');
for k=1:4
    subplot(2,2,k);
    boxplot(T.(fields{k}),T.group);
    title(labels{k}); ylabel('Signal increase (%)'); xlabel('Group');
end
