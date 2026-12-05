% Diagnostic only. Run after adding authorized external tool directories.
required = {'PIMSoftBinary','calcPerfusion','blockAverageDownscale','glob', ...
    'remove_trend_using_filter','filter_signal','smooth_moving_average', ...
    'find_positive_vector_segments','average_epochs','compare_intervals', ...
    'grand_means','montage_3D_to_2D','plot_grand_means', ...
    'draw_rectangles','axis_border','export_fig','panel'};
missing = {};
for k=1:numel(required)
    loc=which(required{k});
    if isempty(loc)
        fprintf('MISSING: %s\n',required{k});
        missing{end+1}=required{k}; %#ok<SAGROW>
    else
        fprintf('FOUND: %s -> %s\n',required{k},loc);
    end
end
fprintf('%d of %d external functions missing.\n',numel(missing),numel(required));
% Presence alone does not establish compatibility or correctness.
