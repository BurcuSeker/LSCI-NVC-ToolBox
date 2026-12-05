%%
% Main program for VesselDiameter
% To launch, just enter 'VesselDiameter' in matlab terminal
% 
clear

% Directories to add to the path (lsm reader, imshow3D)
addpath('lsmread');
addpath('imshow3D');
addpath('bresenham');
%addpath('Chan-Vese');

% Variable to define some parameters
init_thresh = 50; % Initial thresholding to binarize the image
filt_size = 1; % Size of the filter used for preprocessing

% Selector of images 
[file,path] = uigetfile({'*.tiff;*.tif;*.lsm', 'images (*.tiff;*.tif;*.lsm)'}, 'File Selector');
if file== 0; return; end
image_to_read = fullfile( path, file );

% Or manually enter
%image_to_read = 'C:\Users\mgaubert\Desktop\VesselDiameter\ExampleData\2ph_in_vivo_video\Image7.lsm';
%image_to_read = 'C:\Users\mgaubert\Desktop\VesselDiameter\ExampleData\C2-CompilationIn4D.tif';
%image_to_read = 'C:\Users\mgaubert\Desktop\VesselDiameter\ExampleData\2ph_in_vivo_video\Image5.lsm';
%image_to_read = 'G:\311019_CO2ChallengePericyteReporterTexasRed\Image4.lsm';
%image_to_read = 'C:\Users\mgaubert\Desktop\VesselDiameter\ExampleData\2ph_in_vivo_video_Burcu\210\Image3.lsm';

[file_path, file_name, file_ext] = fileparts( image_to_read );


% Read the good format of image
switch file_ext 
    case {'.tif', '.tiff' }
        % Read TIFF images
        fprintf( 'Loading .tif/.tiff image\n');
        
        % Read all frames contained in the file
        for i = 1:size(imfinfo(image_to_read),1)
              data(:,:,i) = imread(image_to_read, i);
        end
        
    case '.lsm'
        % Read .lsm file
        fprintf( 'Loading .lsm image: %s\n', image_to_read);

        %Read image (data1=5D matrix with data; lsminfo_data1=header info)
        [data1 lsminfo_data1] = lsmread( image_to_read );

        data=squeeze(data1);

        first_image=squeeze(data(1, :,:));
        second_image=squeeze(data(2, :,:));
        
        data = permute(data, [2, 3, 1]);
            
    otherwise
        % If nothing enter, close the program
        fprintf( 'Otherwise\n');
        return;
end

% Get screensize
screenSize = get( 0,'ScreenSize' );

% Create the main figure and display the data in it
f1=figure( 'Name', [file_name file_ext], 'IntegerHandle', false );

figureSize = get(f1, 'Position');


% Registration ?
answer_reg = questdlg( 'Do you want to coregister your images (the processing may take a few minutes)?', ...
    'Coregistration?', ...
    'Yes, on first image', 'Yes, on previous image', 'No coregistration', 'No coregistration'); 

switch answer_reg
    case 'Yes, on first image'
        fprintf( 'Registration on first image\n');
        data = registration_data (data, 1);
    case 'Yes, on previous image'
        fprintf( 'Registration on previous image\n');
        data = registration_data (data, 0);
end


% Preprocessing of the data
fprintf( 'Preprocessing starting; includes binarization through Otsu method, hole filling and isolated voxels removal\n');
    
prep_data = preprocessing_data( data, filt_size);

fprintf( 'Preprocessing done\n');





if exist('lsminfo_data1', 'var' )
    %fprintf('Initial binarization of the image using a threshold of %d\n', init_thresh );
        
    imshow3D( prep_data, [], 1, lsminfo_data1 );
else
    %imshow3D( data > init_thresh, [], 1 );
        
    imshow3D( prep_data, [], 1 );
        
end

% Move the display/figure (in order to display the three graphs around the
% image
movegui(f1,[400, screenSize(4)-660] );


% Preprocessing of the data 
% Imclose to remove small dot inside vessels
% followed by imopen to remove isolated voxels
% The preprocessing is done on each 2D image independently since 
% each image represents one acquisition
function prep_data = preprocessing_data( data, filt_size ) 
    prep_data = zeros(size(data));
    binarized_data = zeros(size(data));
        
    for i=1:size( data, 3)
        % Binarize data using Otsu method
        binarized_data(:,:,i) = imbinarize( data(:,:,i) );
        
        % Close isolated voxels inside vessel
        prep_data(:,:,i) = imclose( binarized_data(:,:,i), strel('sphere', filt_size));
        
        % Remove isolated voxels
        prep_data(:,:,i) = imopen( prep_data(:,:,i), strel('sphere', filt_size));
    end

end


% Coregistration of images either on the first image (reference_image = 1) or on
% the image before (reference_image = 0). 
% Rigid coregistration (=6 parameters = translations x/y/z, rotations x/y/z)
function reg_data = registration_data( data, reference_image )
    % Add path to elastix
    addpath(genpath('D:\ProgramInstallations\matlab_libraries\matlab_elastix-master\matlab_elastix-master\code'));
    addpath(genpath('D:\ProgramInstallations\matlab_libraries\matlab_elastix-master\matlab_elastix-master\example_parameter_files'));
    addpath(genpath( 'D:\ProgramInstallations\matlab_libraries\yamlmatlab-master\yamlmatlab-master\'));
    
    % Create empty map which will be used as output
    reg_data = uint8(zeros( size(data)));
    
    nbSlices = size(data, 3);
    
    switch reference_image
        case 1 % First image as reference
            % Define vol1 as reference as save it into the output
            vol_ref = data(:,:, 1);
            reg_data(:,:,1) = data(:,:, 1);

            % Loop to register each slice to the reference (=vol1) using
            % elastix with rigid parameters (no modification of the image,
            % just translation and rotation)
            for i=2:nbSlices
                fprintf( 'Image processed: %d / %d\n', i, nbSlices);
                
                vol_mov = data(:,:,i);

                reg_data(:,:,i) = elastix( vol_mov, vol_ref, [], 'parameters_Rigid.txt' );

                clear vol_mov
            end

        case 0 % Previous image as reference
            reg_data(:,:,1) = data(:,:, 1);
                        
            % Loop to register each slice to the previous one using
            % elastix with rigid parameters (no modification of the image,
            % just translation and rotation)
            for i=2:nbSlices
                fprintf( 'Image processed: %d / %d\n', i, nbSlices);
                
                vol_mov = data(:,:,i);
                vol_ref = data(:,:,i-1);

                reg_data(:,:,i) = elastix( vol_mov, vol_ref, [], 'parameters_Rigid.txt' );

                clear vol_mov;
            end   

        otherwise
            fprintf( 'Wrong reference image selected; It should be 1 (=first image as reference) or 0 (=previous image as reference)\n');
            return
    end
    
end




