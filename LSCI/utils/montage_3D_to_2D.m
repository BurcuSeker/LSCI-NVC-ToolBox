function imgMntg = montage_3D_to_2D(img, nc)
%%

sz = size(img);

%---
if length(sz) < 3
    sz(3) = 1;
end    

%--- determine number of rows and columns to use
if ~exist('nc','var') & length(nc)==1
    nc = ceil(sqrt(sz(3))); %--- number of columns
end
nr = ceil(sz(3)/nc); %--- number of row

if length(sz)~=3
    error('''montage_3D_to_2D'' works only for 3D volumes! Your data are %dD!', length(sz))
end
    
%--- montage of slices into one 2D image
% imgMntg = nan(sz(2)*nr, sz(1)*nc); %--- acount for the flipping of slices (1.dim and 2.dim are exchanged)
imgMntg = nan(sz(1)*nr, sz(2)*nc);
for iS=1:sz(3)
    kr = ceil(iS/nc);
    kc = mod(iS-1,nc)+1;
    %fprintf('row=%d; col=%d\n', kr,kc)
%     rx = sz(2)*(kr-1)+1:sz(2)*(kr);
%     ry = sz(1)*(kc-1)+1:sz(1)*(kc);
%     imgMntg(rx,ry) = rot90(img(:,:,iS));
    rx = sz(1)*(kr-1)+1:sz(1)*(kr);
    ry = sz(2)*(kc-1)+1:sz(2)*(kc);
    imgMntg(rx,ry) = img(:,:,iS);
end

%%
% figure;
% imagesc(imgMntg)