% Inspect a stored response map without assuming its subject identity.
root = fileparts(fileparts(mfilename('fullpath')));
S = load(fullfile(root,'example_data','perfusion_maps.mat'));
k = 1; % stored array index, not the public subject ID
figure('Color','w');
subplot(1,2,1); imagesc(S.ratio(:,:,k),[0 15]); axis image off; colorbar; title('Stored response map (%)');
subplot(1,2,2); imagesc(S.ratioSmooth(:,:,k),[0 15]); axis image off; colorbar; title('Stored smoothed map (%)');
