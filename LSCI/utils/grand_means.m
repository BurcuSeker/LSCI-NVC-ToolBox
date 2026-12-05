function [ratioGroupMean, nDays, nGroups] = grand_means(DS, M, ratio, maskBorders, subtractSham)
% function [ratioGroupMean, nDays, nGroups] = grand_means(DS, M, ratio, maskBorders)
%
% modified from function mount_images_for_summary.m
%
% Input:
%   subtractSham    - logical, indicating whether images should be devided 
%                     by the corresponding gand mean in the sham group
%
%

%% create spherical mask
diameter = size(ratio,1);
% radius = diameter/2 - 2;
radius = diameter/2 - maskBorders;
imgMask = create_spherical_mask(diameter, radius);
% figure;
% imagesc(imgMask>0)
% axis equal tight
%%
nRows = size(M,1);
ratioGroupMean = cell(nRows,1);
matrixAnimal = cell(nRows,size(M,2));
uG = cell(nRows,1);
for i=1:nRows
    idxL = M(i, ~isnan(M(i,:)) );
    matrixAnimal(i,1:length(idxL)) = DS.animal(idxL);
    uG(i) = DS.group(idxL(1));
    ratioGroupMean{i} = mean(ratio(:,:,idxL), 3);
end
%---
% matrixAnimal
% uG

%%
G = tabulate(uG(:,1));
G = cell2table(G(:,1:2),'VariableNames',{'group','nDays'});
nDays = unique(G.nDays);
if length(nDays)>1
    disp(G)
    error('all groups need to have same number of days')
end
nGroups = height(G);
%%
%---
if exist('subtractSham','var') && subtractSham
    ratioGroupMeanT = ratioGroupMean(1:nDays);
    for i=1:nRows
        % idxL = M(i, ~isnan(M(i,:)) );
        % ratio(:,:,idxL) = bsxfun(@rdivide, ratio(:,:,idxL), ratioGroupMeanT{mod(i-1,nDays)+1}) * 100;
        ratioGroupMean{i} = (ratioGroupMean{i} ./ ratioGroupMeanT{mod(i-1,nDays)+1}) * 100;
    end
end






