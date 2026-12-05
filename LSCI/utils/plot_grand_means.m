function [hf, ha] = plot_grand_means(nDays, nGroups, RGM, clim, cmap, addContour, nContours, RGMS, titleStr)

%%
if ~exist('addContour', 'var') || isempty(addContour)
    addContour = 'none';
else
    if ~exist('nContours', 'var') || isempty(nContours)
        nContours = 5;
    end
    if ~exist('RGMS', 'var') || isempty(RGMS)
        RGMS = RGM;
    end
end
%---
if ~exist('clim', 'var') || isempty(clim)
    clim = round(prctile(RGM(:), [1 99]));
end
%---
if ~exist('cmap', 'var') || isempty(cmap)
    cmap = parula(64);
end
%---
if ~exist('titleStr', 'var') || isempty(titleStr)
    titleStr = 'signal increase [%]';
end

%% create sphereical mask
sz = size(RGM);
nrows = sz(1)/nGroups;
ncols = sz(2)/nDays;
if nrows ~= ncols
    error('tiles of image have unequal edge lengths')
end
%%
maskBorders =2;
diameter = ncols;
% radius = diameter/2 - 2;
radius = diameter/2 - maskBorders;
imgMask = create_spherical_mask(diameter, radius);
% figure;
% imagesc(imgMask>0)
% axis equal tight
%% mask input
RGM_mask = montage_3D_to_2D(repmat(imgMask,1,1,nGroups*nDays),nDays);
RGM(RGM_mask==0) = NaN;
RGMS(RGM_mask==0) = NaN;


%% plot the grand means
hf = figure;
hf.Position = [521 243 1097 694];
hf.Color = [1 1 1];
hf.Colormap = cmap;
% hf.Colormap = [flipud(hot(24)); parula(24*3)];

%---
ha = axes;
ha.CLim = clim;
% ha.CLim = [-5 15];
ha.Color = [.94 .94 .94];
% RGM2rAlpha = ~isnan(RGM2r) & imgGroupsAlpha;
image('XData', [1,size(RGM,2)], 'YData', [size(RGM,1),1], 'CData', RGM, 'CDataMapping', 'scaled', 'AlphaData', RGM_mask)
% image('XData', [1,size(RGM2rs,2)], 'YData', [size(RGM2rs,1),1], 'CData', RGM2rs, 'CDataMapping', 'scaled', 'AlphaData', RGM2rAlpha)
axis equal tight off
% ylabel('sham                stroke',...
%     'FontSize',18,'FontWeight','bold')
% title(titleStr,'FontSize',20)
ha.XTick =[];
ha.YTick =[];
colorbar


%%
if strcmp(addContour, 'common')
    %% calucalte common contours
    M = contourc(flipud(RGMS),nContours);
    %% add contour
    hold on
    idx = 1;
    k=1;
    hp=[];
    while idx<size(M,2)
        hp(k)=plot(M(1,idx+1:idx+M(2,idx)), M(2,idx+1:idx+M(2,idx)), 'LineWidth',1, 'Color', 'k');
        idx = idx+M(2,idx)+1;
        k=k+1;
    end
    


elseif strcmp(addContour, 'individual')
    %% calculate contours individually
    C = cell(0);
    for iC=1:nDays*nGroups
        %---
        k = mod(iC-1,nDays)+1;
        kk = ceil(iC/5);
        %---
        x1 = (kk-1)*120+1;
        x2 = kk*120;
        %---
        y1 = (k-1)*120+1;
        y2 = y1+120-1;
        
        C{iC} = contourc(flipud(RGMS(x1:x2,y1:y2)),nContours);
        idx = 1;
        while idx<size(C{iC},2)
            C{iC}(1,idx+1:idx+C{iC}(2,idx)) = C{iC}(1,idx+1:idx+C{iC}(2,idx)) + (y1 - 1);
            C{iC}(2,idx+1:idx+C{iC}(2,idx)) = C{iC}(2,idx+1:idx+C{iC}(2,idx)) + ((nGroups-1)*120+1-x1);
            idx = idx+C{iC}(2,idx)+1;
        end
    end
    
    %% add contour
    hold on
    for iC = 1:length(C)
        idx = 1;
        while idx<size(C{iC},2)
            
            plot(C{iC}(1,idx+1:idx+C{iC}(2,idx)), C{iC}(2,idx+1:idx+C{iC}(2,idx)), 'LineWidth',1, 'Color', 'k')
            idx = idx+C{iC}(2,idx)+1;
            
        end
    end
    
elseif strcmp(addContour, 'stats')
    %% controus representing pvalues
    hold on
    contour(flipud(RGMS), [.05 .05], 'r','LineWidth',2, 'ShowText', 'on')
%     contour(flipud(RGMS), [0.10 .20], 'k','LineWidth',1, 'ShowText', 'on')    
    contour(flipud(RGMS), [0.15 .15], 'k','LineWidth',1, 'ShowText', 'on')    
end
