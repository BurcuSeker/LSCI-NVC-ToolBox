function [y, z] = remove_trend_using_filter(x, fps, cutoff)
% function [y, z] = remove_trend_using_filter(x, fps)
%
% Input:
%   x       - 2D matrix with input signal timecourses (time x pixel)
%   fps     - frames per second (sampling rate/frequency in Hz)
%
% Output:
%   y       - filtered signal (2D matrix)
%   z       - filtered signal plus mean of the original signal time-course (2D matrix)
%%
if ~exist('cutoff','var') || isempty(cutoff)
    cutoff = 0.004;
end

%%
fprintf('Cutoff frequency = %g Hz\n', cutoff)
%% filter the signal
y = filter_signal(x, fps, 'highpass', cutoff);
% y = filter_signal(x, fps, 'ideal', [cutoff 0]);

%% add mean to the filtered signal
if nargout==2
    z = bsxfun(@plus, y, mean(x));
end

%%
% figure;
% plot(x, 'LineWidth',1); hold on
% plot(y,'LineWidth',1)
% plot(z,'LineWidth',1)


