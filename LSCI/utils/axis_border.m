function axis_border(ax, prct, lineWidth)
% function axis_border(ax, prct, lineWidth)
%
% ax    - axes handle (defaults to current axis)
% prct  - percentage of axis limits to be added to each "tight" axis
% lineWidth  - numeric value, to adjust line width
%
%%
if ~exist('lineWidth','var')
    % lineWidth=0.5;
    lineWidth=NaN;
end
%%
if ~exist('ax','var') || isempty(ax)
    ax = gca;
end
%%
if exist('prct','var') && ~isempty(prct) && prct>=0
    %%
    axes(ax);
    axis tight
    %%
    xb = range(xlim)*(prct/100);
    yb = range(ylim)*(prct/100);
    
    %%
    if yb/xb > 3 || xb/yb > 3
        %--- each axis individualy
        xx = xlim + [-xb xb];
        xlim(xx);
        %---
        yy = ylim + [-yb yb];
        ylim(yy);
    else
        %--- both axis equal border
        bb = max(xb,yb);
        %---
        xx = xlim + [-bb bb];
        xlim(xx);
        %---
        yy = ylim + [-bb bb];
        ylim(yy);
        
    end
    if ~isempty(findobj(gca, 'Type', 'Histogram', '-or', 'Type', 'bar'))
       yy = ylim;
       ylim([0 yy(2)]);
    end
end

%% Adjust LineWidth
if ~isnan(lineWidth)
    hl = findobj(ax, 'Type','Line');
    for i=1:length(hl)
        hl(i).LineWidth = lineWidth;
        % hl(i).LineWidth = 1.5;
        % hl(i).MarkerSize = 6
    end
end

%% Adjust FontSizes
ax.FontSize = 12;
ax.LabelFontSizeMultiplier = ax.LabelFontSizeMultiplier * 1.1;
ax.TitleFontSizeMultiplier = ax.TitleFontSizeMultiplier * 1.1;

%% Adjust XTicks (for line plots only)
hl = findobj(ax, 'Type', 'Line');
if ~isempty(hl)
    xdata = {hl.XData}';
    xdataU = unique([xdata{:}]);
    xdataEq = cellfun(@(x) ismember(x, xdataU), xdata, 'UniformOutput', false);
    if all([xdataEq{:}]==1) && all(mod(xdataU,1)==0) && length(xdataU)<=10
       ax.XTick = xdataU;
    end
end
