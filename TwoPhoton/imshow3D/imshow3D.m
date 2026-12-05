function  imshow3D( Img, disprange, initS, lsminfo_data1 )
%IMSHOW3D displays 3D grayscale or RGB images in a slice by slice fashion
%with mouse-based slice browsing and window and level adjustment control,
%and auto slice browsing control.
%
% Usage:
% imshow3D ( Image )
% imshow3D ( Image , [] )
% imshow3D ( Image , [LOW HIGH] )
% imshow3D ( Image , [] , initsn )
%   
%    Image:      3D image MxNxKxC (K slices of MxN images) C is either 1
%                (for grayscale images) or 3 (for RGB images)  
%    [LOW HIGH]: display range that controls the display intensity range of
%                a grayscale image (default: the broadest available range)
%    initsn:     The slice number to be displayed initially (default:
%                mid-slice number) 
%
% Use the scroll bar or mouse scroll wheel to switch between slices. To
% adjust window and level values keep the mouse right button pressed, and
% drag the mouse up and down (for level adjustment) or right and left (for
% window adjustment). Window and level adjustment control works only for
% grayscale images.
% "Play" button displays all the slices as a sequence of frames. The time
% interval value can also be adjusted (default time interval is 100 ms).
% 
% "Auto W/L" button adjust the window and level automatically for grayscale
% images.
%
% While "Fine Tune" checkbox is checked the window/level adjustment gets 16
% times less sensitive to mouse movement, to make it easier to control
% display intensity rang.
%
% Note: The sensitivity of mouse-based window and level adjustment is set
% based on the user-defined display intensity range; the wider the range,
% the more sensitivity to mouse drag.
% 
% Note: IMSHOW3DFULL is a newer version of IMSHOW3D (also available on
% MathWorks) that displays 3D grayscale or RGB images from three
% perpendicular views (i.e., axial, sagittal, and coronal).
% 
%   Example
%   --------
%       % To display an image (MRI example)
%       load mri 
%       Image = squeeze(D); 
%       figure, 
%       imshow3D(Image) 
%
%       % To display the image, and adjust the display range
%       figure,
%       imshow3D(Image,[20 100]);
%
%       % To define the initial slice number
%       figure,
%       imshow3D(Image,[],5);
%
%   See also IMSHOW.

%
% - Maysam Shahedi (mshahedi@gmail.com)
% - Released: 1.0.0   Date: 2013/04/15
% - Revision: 1.1.0   Date: 2013/04/19
% - Revision: 1.5.0   Date: 2016/09/22
% - Revision: 1.6.0   Date: 2018/06/07
% - Revision: 1.6.1   Date: 2018/10/29
% - Improvement for VesselDiameter; Date: 2020/08/04
% (malo.gaubert@med.uni-muenchen.de)
% 

% Modifiable by user
discardedFramesForNewBaseline = 10;
nbFramesForMean = 4;


sno = size(Img,3);  % number of slices
S = round(sno/2);

PlayFlag = false;   % Play flag, playing when it is 'True'
Tinterv = 100;

pointCoordinates = [];
pointCoordinatesLineMulSize = [];
drawnLines = gobjects(0);
lineColor = getHsvColors();
nbLines=0;

%pixelVal=[];
[~, ~, nbImages] = size( Img);
% Max: 10 lignes
pixelVal = nan( 10, nbImages, 10000 );
vesselDiam = nan(20, nbImages);
vesselDiamMeanFrames = nan(20, nbImages);
pixelValMultiLines = nan(3, 10, nbImages, 10000);
vesselDiamMultiLines = nan(20, nbImages);
tabPeaks = nan( 20, 20, 6 );
tabPeaksMeanFrames = nan( 20, 20, 6 );

% Threshold used to compute the detection of peak (= % of change with
% baseline value)
thresholdChangeDectection = 2;
nbFramesForBaseline = 10; 
nbFramesMinForPeak = 20;
framesInterval = 2;

% figures used to draw the graphs
figGraph = 0;
figGraphMultiLines = 0;
figGraphMeanFrames = 0;
figGraphMeanFramesChanges = 0;
figGraphMeanFramesMaxDilation=0;

global InitialCoord;

MinV = 0;
MaxV = max(Img(:));
LevV = (double( MaxV) + double(MinV)) / 2;
Win = double(MaxV) - double(MinV);
WLAdjCoe = (Win + 1)/1024;
FineTuneC = [1 1/16];    % Regular/Fine-tune mode coefficients

if isa(Img,'uint8')
    MaxV = uint8(Inf);
    MinV = uint8(-Inf);
    LevV = (double( MaxV) + double(MinV)) / 2;
    Win = double(MaxV) - double(MinV);
    WLAdjCoe = (Win + 1)/1024;
elseif isa(Img,'uint16')
    MaxV = uint16(Inf);
    MinV = uint16(-Inf);
    LevV = (double( MaxV) + double(MinV)) / 2;
    Win = double(MaxV) - double(MinV);
    WLAdjCoe = (Win + 1)/1024;
elseif isa(Img,'uint32')
    MaxV = uint32(Inf);
    MinV = uint32(-Inf);
    LevV = (double( MaxV) + double(MinV)) / 2;
    Win = double(MaxV) - double(MinV);
    WLAdjCoe = (Win + 1)/1024;
elseif isa(Img,'uint64')
    MaxV = uint64(Inf);
    MinV = uint64(-Inf);
    LevV = (double( MaxV) + double(MinV)) / 2;
    Win = double(MaxV) - double(MinV);
    WLAdjCoe = (Win + 1)/1024;
elseif isa(Img,'int8')
    MaxV = int8(Inf);
    MinV = int8(-Inf);
    LevV = (double( MaxV) + double(MinV)) / 2;
    Win = double(MaxV) - double(MinV);
    WLAdjCoe = (Win + 1)/1024;
elseif isa(Img,'int16')
    MaxV = int16(Inf);
    MinV = int16(-Inf);
    LevV = (double( MaxV) + double(MinV)) / 2;
    Win = double(MaxV) - double(MinV);
    WLAdjCoe = (Win + 1)/1024;
elseif isa(Img,'int32')
    MaxV = int32(Inf);
    MinV = int32(-Inf);
    LevV = (double( MaxV) + double(MinV)) / 2;
    Win = double(MaxV) - double(MinV);
    WLAdjCoe = (Win + 1)/1024;
elseif isa(Img,'int64')
    MaxV = int64(Inf);
    MinV = int64(-Inf);
    LevV = (double( MaxV) + double(MinV)) / 2;
    Win = double(MaxV) - double(MinV);
    WLAdjCoe = (Win + 1)/1024;
elseif isa(Img,'logical')
    MaxV = 0;
    MinV = 1;
    LevV =0.5;
    Win = 1;
    WLAdjCoe = 0.1;
end    

SFntSz = 9;
txtFntSz = 10;
LVFntSz = 9;
WVFntSz = 9;
BtnSz = 10;

% Get the information on the voxel size; if not available, assume that
% pixSizeX and pixSizeY are 1
pixSizeX = 1; pixSizeY = 1;
if exist( 'lsminfo_data1','var' )
    pixSizeX = lsminfo_data1.voxSizeX;
    pixSizeY = lsminfo_data1.voxSizeY;
    fprintf( "Voxel size: %.3f x %.3f µm - computed from header of the image.\n", pixSizeX*1000000, pixSizeY*1000000 );
else
    fprintf( "The voxel size was not computed from header => default value: 1 x 1.\n");
end


if (nargin < 3)
    S = round(sno/2);
else
    S = initS;
    if S > sno
        S = sno;
        warning('Initial slice number out of range');
    elseif S < 1
        S = 1;
        warning('Initial slice number out of range');
    end
end

if (nargin < 2)
    [Rmin Rmax] = WL2R(Win, LevV);
elseif numel(disprange) == 0
    [Rmin Rmax] = WL2R(Win, LevV);
else
    LevV = (double(disprange(2)) + double(disprange(1))) / 2;
    Win = double(disprange(2)) - double(disprange(1));
    WLAdjCoe = (Win + 1)/1024;
    [Rmin Rmax] = WL2R(Win, LevV);
end

clf
axes('position',[0,0.2,1,0.8]), imshow(squeeze(Img(:,:,S,:)), [Rmin Rmax])

FigPos = get(gcf,'Position');
S_Pos = [30 45 uint16(FigPos(3)-100)+1 20];
Stxt_Pos = [30 65 uint16(FigPos(3)-100)+1 15];
Wtxt_Pos = [20 18 60 20];
Wval_Pos = [75 20 50 20];
Ltxt_Pos = [130 18 45 20];
Lval_Pos = [170 20 50 20];
Btn_Pos = [240 20 70 20];
ChBx_Pos = [320 20 80 20];
Play_Pos = [uint16(FigPos(3)-100)+40 45 30 20];
Time_Pos = [uint16(FigPos(3)-100)+35 20 40 20];
Ttxt_Pos = [uint16(FigPos(3)-100)-50 18 90 20];

% W/L Button styles:
WL_BG = ones(Btn_Pos(4),Btn_Pos(3),3)*0.85;
WL_BG(1,:,:) = 1; WL_BG(:,1,:) = 1; WL_BG(:,end-1,:) = 0.6; WL_BG(:,end,:) = 0.4; WL_BG(end,:,:) = 0.4;

% Play Button styles:
Play_BG = ones(Play_Pos(4),Play_Pos(3),3)*0.85;
Play_BG(1,:,:) = 1; Play_BG(:,1,:) = 1; Play_BG(:,end-1,:) = 0.6; Play_BG(:,end,:) = 0.4; Play_BG(end,:,:) = 0.4;
Play_Symb = [0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1; 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1; 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1;...
             0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1; 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1; 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1;...
             0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0; 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1; 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1;...
             0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1; 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1; 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1;...
             0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1];
Play_BG(floor((Play_Pos(4)-13)/2)+1:floor((Play_Pos(4)-13)/2)+13,floor(Play_Pos(3)/2)-7:floor(Play_Pos(3)/2)+6,:) = ...
    repmat(Play_Symb,1,1,3) .* Play_BG(floor((Play_Pos(4)-13)/2)+1:floor((Play_Pos(4)-13)/2)+13,floor(Play_Pos(3)/2)-7:floor(Play_Pos(3)/2)+6,:);
Pause_BG = ones(Play_Pos(4),Play_Pos(3),3)*0.85;
Pause_BG(1,:,:) = 1; Pause_BG(:,1,:) = 1; Pause_BG(:,end-1,:) = 0.6; Pause_BG(:,end,:) = 0.4; Pause_BG(end,:,:) = 0.4;
Pause_Symb = repmat([0, 0, 0, 1, 1, 1, 1, 0, 0, 0],13,1);
Pause_BG(floor((Play_Pos(4)-13)/2)+1:floor((Play_Pos(4)-13)/2)+13,floor(Play_Pos(3)/2)-5:floor(Play_Pos(3)/2)+4,:) = ...
    repmat(Pause_Symb,1,1,3) .* Pause_BG(floor((Play_Pos(4)-13)/2)+1:floor((Play_Pos(4)-13)/2)+13,floor(Play_Pos(3)/2)-5:floor(Play_Pos(3)/2)+4,:);


if sno > 1
    shand = uicontrol('Style', 'slider','Min',1,'Max',sno,'Value',S,'SliderStep',[1/(sno-1) 10/(sno-1)],'Position', S_Pos,'Callback', {@SliceSlider, Img});
    stxthand = uicontrol('Style', 'text','Position', Stxt_Pos,'String',sprintf('Slice# %d / %d',S, sno), 'FontSize', SFntSz);
    playhand = uicontrol('Style', 'pushbutton','Position', Play_Pos, 'Callback' , @Play);
    set(playhand, 'cdata', Play_BG)
    ttxthand = uicontrol('Style', 'text','Position', Ttxt_Pos,'String','Interval (ms): ',  'FontSize', txtFntSz);
    timehand = uicontrol('Style', 'edit','Position', Time_Pos,'String',sprintf('%d',Tinterv), 'BackgroundColor', [1 1 1], 'FontSize', LVFntSz,'Callback', @TimeChanged);
else
    stxthand = uicontrol('Style', 'text','Position', Stxt_Pos,'String','2D image', 'FontSize', SFntSz);
end    

uicontrol( 'Style', 'text', 'Position', [10 20 110 18], 'String', 'Frame interval (s):',  'FontSize', txtFntSz);
uicontrol('Style', 'edit','Position', [125 20 30 18], 'String', framesInterval, 'FontSize', WVFntSz, 'Callback' , @updateFramesInterval_callback );


%ltxthand = uicontrol('Style', 'text','Position', Ltxt_Pos,'String','Level: ',  'FontSize', txtFntSz);
%wtxthand = uicontrol('Style', 'text','Position', Wtxt_Pos,'String','Window: ',  'FontSize', txtFntSz);
%lvalhand = uicontrol('Style', 'edit','Position', Lval_Pos,'String',sprintf('%6.0f',LevV), 'BackgroundColor', [1 1 1], 'FontSize', LVFntSz,'Callback', @WinLevChanged);
%wvalhand = uicontrol('Style', 'edit','Position', Wval_Pos,'String',sprintf('%6.0f',Win), 'BackgroundColor', [1 1 1], 'FontSize', WVFntSz,'Callback', @WinLevChanged);
Btnhand = uicontrol('Style', 'pushbutton','Position', Btn_Pos,'String','Clear', 'FontSize', BtnSz, 'Callback' , @clearLinesCallback);
%set(Btnhand, 'cdata', WL_BG)
%ChBxhand = uicontrol('Style', 'checkbox','Position', ChBx_Pos,'String','Fine-tune', 'FontSize', txtFntSz);

% UIcontrol for % change (default value = thresholdChangeDectection)
uicontrol('Style', 'text','Position', [10 2 110 18],'String','% change:',  'FontSize', txtFntSz);
thChHand = uicontrol( 'Style', 'edit','Position', [100 2 40 18], 'String', thresholdChangeDectection, 'FontSize', WVFntSz, 'Callback' , @updateChangeDetection_callback );

% UIcontrol for number of frames to calculate the baselines 
uicontrol('Style', 'text','Position', [140 2 130 18],'String','Frame baseline:',  'FontSize', txtFntSz);
frBlHand = uicontrol( 'Style', 'edit','Position', [260 2 30 18], 'String', nbFramesForBaseline, 'FontSize', WVFntSz, 'Callback' , @updateFramesBaseline_callback );

% UIcontrol for number of frames > (or <) baseline*thresholdChangeDetection
% to say it it a peak
uicontrol('Style', 'text','Position', [290 2 140 18],'String','Frame min peaks:',  'FontSize', txtFntSz);
frMinPeakHand = uicontrol( 'Style', 'edit','Position', [420 2 30 18], 'String', nbFramesMinForPeak, 'FontSize', WVFntSz, 'Callback' , @updateFramesMinForPeak_callback );

% Uicontrol from the extraction of diameters from each lines
Btnextract = uicontrol('Style', 'pushbutton','Position', [460 2 80 18],'String','Extraction', 'FontSize', BtnSz, 'Callback' , @ExtractionVesselDiamater);

set (gcf, 'WindowScrollWheelFcn', @mouseScroll);
set (gcf, 'ButtonDownFcn', @mouseClick);
set(get(gca,'Children'),'ButtonDownFcn', @mouseClick);
set(gcf,'WindowButtonUpFcn', @mouseRelease)
set(gcf,'ResizeFcn', @figureResized)
set( gcf, 'CloseRequestFcn',@closeAllWindowsCallback );



    function fn(hObject, eventdata, handles)
        
        
        %a = uicontrol(hObject)
        delete(hObject);
        
        redrawGraphs();

        
        
    end

%%
% When closing the main window, close also the opened graphs if they exist
%
function closeAllWindowsCallback(src, callbackdata)
    % Delete the main window
    delete(gcf);
    
    % Delete all graphs if they are displayed
    if figGraph ~= 0
        delete(figGraph);
    end
    if figGraphMeanFrames ~= 0
        delete(figGraphMeanFrames);
    end
    if figGraphMultiLines ~= 0
        delete(figGraphMultiLines);
    end
    if figGraphMeanFramesChanges ~= 0
        delete(figGraphMeanFramesChanges);
    end
    if figGraphMeanFramesMaxDilation ~= 0
        delete(figGraphMeanFramesMaxDilation);
    end
    
end
%%

%%
% Callback called when the minimum number of frames to define a peak
% is modified (user press enter or move out from the text field)
function updateChangeDetection_callback(hObject, eventdata, handles)
    % hObject    handle to edit1 (see GCBO)
    % eventdata  reserved - to be defined in a future version of MATLAB
    % handles    structure with handles and user data (see GUIDATA)
    % Hints: get(hObject,'String') returns contents of edit1 as text
    % str2double(get(hObject,'String')) returns contents as a double

    % Get the new value
    input = str2double(get(hObject,'String'));

    % If not a numerical value => error
    if isnan(input)
        errordlg('You must enter a numeric value', 'Invalid Input', 'modal')
        uicontrol(hObject)
        return
    else
        % If new value different than the old one, redraw the graphs
        if input ~= thresholdChangeDectection
            thresholdChangeDectection = input;


            % Compute the new peak for each lines

            redrawGraphs();

        end
    end
end




%%
% Callback called when the minimum number of frames to define a peak
% is modified (user press enter or move out from the text field)
function updateFramesInterval_callback(hObject, eventdata, handles)
    % hObject    handle to edit1 (see GCBO)
    % eventdata  reserved - to be defined in a future version of MATLAB
    % handles    structure with handles and user data (see GUIDATA)
    % Hints: get(hObject,'String') returns contents of edit1 as text
    % str2double(get(hObject,'String')) returns contents as a double

    % Get the new value
    input = str2double(get(hObject,'String'));

    % If not a numerical value => error
    if isnan(input)
        errordlg('You must enter a numeric value', 'Invalid Input', 'modal')
        uicontrol(hObject)
        return
    else
        % If new value different than the old one, redraw the graphs
        if input ~= framesInterval
            framesInterval = input;               

            % Compute the new peak for each lines

            redrawGraphs();
            if figGraphMeanFramesMaxDilation ~= 0
                clf(figGraphMeanFramesMaxDilation);
                drawGraphVesselDilationMax(figGraphMeanFramesMaxDilation, nbLines, tabPeaksMeanFrames, vesselDiamMeanFrames, true );
            end
        end
    end
end


%%
 % Callback called when the minimum number of frames to define a peak
 % is modified (user press enter or move out from the text field)
function updateFramesBaseline_callback(hObject, eventdata, handles)
    % hObject    handle to edit1 (see GCBO)
    % eventdata  reserved - to be defined in a future version of MATLAB
    % handles    structure with handles and user data (see GUIDATA)
    % Hints: get(hObject,'String') returns contents of edit1 as text
    % str2double(get(hObject,'String')) returns contents as a double

    % Get the new value
    input = str2double(get(hObject,'String'));

    % If not a numerical value => error
    if isnan(input)
        errordlg('You must enter a numeric value', 'Invalid Input', 'modal')
        uicontrol(hObject)
        return
    else
        % If new value different than the old one, redraw the graphs
        if input ~= nbFramesForBaseline
            nbFramesForBaseline = input;


            % Compute the new peak for each lines

            redrawGraphs();

        end
    end
end


 %%
 % Callback called when the minimum number of frames to define a peak
 % is modified (user press enter or move out from the text field)
function updateFramesMinForPeak_callback(hObject, eventdata, handles)
    % hObject    handle to edit1 (see GCBO)
    % eventdata  reserved - to be defined in a future version of MATLAB
    % handles    structure with handles and user data (see GUIDATA)
    % Hints: get(hObject,'String') returns contents of edit1 as text
    % str2double(get(hObject,'String')) returns contents as a double

    % Get the new value
    input = str2double(get(hObject,'String'));

    % If not a numerical value => error
    if isnan(input)
        errordlg('You must enter a numeric value', 'Invalid Input', 'modal')
        uicontrol(hObject)
        return
    else
        % If new value different than the old one, redraw the graphs
        if input ~= nbFramesMinForPeak
            nbFramesMinForPeak = input;


            % Compute the new peak for each lines

            redrawGraphs();

        end
    end
end


%%
% Callback called when the Clear button is pressed.
% Remove all lines and points drawn and update graphs
function clearLinesCallback(hObject, eventdata, handles)

    fprintf("********* Clear all lines & graphs ***********\n");

    % Get all items in the figure and delete them
    data = get(gca,'children');        
    for i=1:length(data)            
        if ~strcmp( class(data(i)), 'matlab.graphics.primitive.Image')
            delete(data(i));
        end
    end

    % Clear all graphs if they exist
    if figGraph ~= 0
        clf(figGraph);
    end
    if figGraphMeanFrames ~= 0
        clf(figGraphMeanFrames);
    end
    if figGraphMultiLines ~= 0
        clf(figGraphMultiLines);
    end
    if figGraphMeanFramesChanges ~= 0
        clf(figGraphMeanFramesChanges);
    end
    if figGraphMeanFramesMaxDilation ~= 0
        clf(figGraphMeanFramesMaxDilation);
    end

    % Clear also all variables containing the lines, points and peaks
    tabPeaksMeanFrames = nan( 20, 20, 6 );        
    pointCoordinates = [];
    pointCoordinatesLineMulSize = [];
    drawnLines = gobjects(0);
    lineColor = getHsvColors();
    [~, ~, nbImages] = size( Img);
    pixelVal = nan( 10, nbImages, 10000 );
    vesselDiam = nan(20, nbImages);
    vesselDiamMeanFrames = nan(20, nbImages);
    pixelValMultiLines = nan(3, 10, nbImages, 10000);
    vesselDiamMultiLines = nan(20, nbImages);
    tabPeaks = nan( 20, 20, 6 );
    tabPeaksMeanFrames = nan( 20, 20, 6 );
    nbLines=0;


end

%%
% Redraw all graphs with peaks
function redrawGraphs()

    % Get all peaks
    for i = 1:nbLines
        tabPeaksMeanFrames(i, :, :) = getPeaksRecursive( vesselDiamMeanFrames, i, nbFramesForBaseline );
    end

    % Clear the current graphs
    clf( figGraphMeanFrames);
    clf( figGraphMeanFramesChanges);
    clf( figGraphMeanFramesMaxDilation);

    % Redraw the graphs (vessel diameters and peaks)
    drawGraphsVesselDiam( figGraphMeanFrames, nbLines, vesselDiamMeanFrames );
    %drawGraphsVesselDiam( figGraphMeanFramesChanges, nbLines, vesselDiamMeanFrames, true );
    drawPeakLineOnGraph( figGraphMeanFrames, nbLines, tabPeaksMeanFrames, vesselDiamMeanFrames, false );
    %drawPeakLineOnGraph( figGraphMeanFramesChanges, nbLines, tabPeaksMeanFrames, vesselDiamMeanFrames, true );
    drawGraphsVesselDiamChange( figGraphMeanFramesChanges, nbLines, tabPeaksMeanFrames );
    drawGraphVesselDilationMax( figGraphMeanFramesMaxDilation, nbLines, tabPeaksMeanFrames, vesselDiamMeanFrames, true );

end


%% -=< Figure resize callback function >=-
function figureResized(object, eventdata)
    FigPos = get(gcf,'Position');
    S_Pos = [30 45 uint16(FigPos(3)-100)+1 20];
    Stxt_Pos = [30 65 uint16(FigPos(3)-100)+1 15];
    Play_Pos = [uint16(FigPos(3)-100)+40 45 30 20];
    Time_Pos = [uint16(FigPos(3)-100)+35 20 40 20];
    Ttxt_Pos = [uint16(FigPos(3)-100)-50 18 90 20];
    if sno > 1
        set(shand,'Position', S_Pos);
        set(playhand, 'Position', Play_Pos)
        set(ttxthand, 'Position', Ttxt_Pos)
        set(timehand, 'Position', Time_Pos)	   
    end
    set(stxthand,'Position', Stxt_Pos);
    set(ltxthand,'Position', Ltxt_Pos);
    set(wtxthand,'Position', Wtxt_Pos);
    set(lvalhand,'Position', Lval_Pos);
    set(wvalhand,'Position', Wval_Pos);
    set(Btnhand,'Position', Btn_Pos);
    set(ChBxhand,'Position', ChBx_Pos);
end

%% -=< Slice slider callback function >=-
function SliceSlider (hObj, event, Img)
    S = round(get(hObj,'Value'));

    % Update only the 3D Image
    data = get(gca,'children');
    imgPos = length(data);
    img = data(imgPos);
    set(img,'cdata',squeeze(Img(:,:,S,:)))

    %set(get(gca,'children'),'cdata',squeeze(Img(:,:,S,:)))



    caxis([Rmin Rmax])
    if sno > 1
        set(stxthand, 'String', sprintf('Slice# %d / %d',S, sno));
    else
        set(stxthand, 'String', '2D image');
    end
end

%% -=< Mouse scroll wheel callback function >=-
    function mouseScroll (object, eventdata)
        UPDN = eventdata.VerticalScrollCount;
        S = S - UPDN;
        if (S < 1)
            S = 1;
        elseif (S > sno)
            S = sno;
        end
        if sno > 1
            set(shand,'Value',S);
            set(stxthand, 'String', sprintf('Slice# %d / %d',S, sno));
        else
            set(stxthand, 'String', '2D image');
        end
        
        % Update only the 3D Image
        data = get(gca,'children');
        imgPos = length(data);
        img = data(imgPos);
        set(img,'cdata',squeeze(Img(:,:,S,:)));
        %set(get(gca,'children'),'cdata',squeeze(Img(:,:,S,:)))
        
    end

%% -=< Mouse button released callback function >=-
    function mouseRelease (object,eventdata)
        set(gcf, 'WindowButtonMotionFcn', '')
    end

%% -=< Mouse click callback function >=-
    function mouseClick (object, eventdata)
        if ~strcmp( class(object), 'matlab.graphics.primitive.Image');return;end;
        
        MouseStat = get(gcbf, 'SelectionType');
        if (MouseStat(1) == 'a')        %   RIGHT CLICK
            InitialCoord = get(0,'PointerLocation');
            set(gcf, 'WindowButtonMotionFcn', @WinLevAdj);
        
        elseif strcmp(MouseStat,  'normal')        %   LEFT CLICK
       
            % Get the coordinates of the point
            % and add them in table pointCoordinates
            [nbPoint, ~] = size( pointCoordinates );
            nbPoint = nbPoint + 1;
            pointCoordinates(nbPoint, 1) = eventdata.IntersectionPoint(1);
            pointCoordinates(nbPoint, 2) = eventdata.IntersectionPoint(2);
            
            % Draw the point
            hold on;
            plot( pointCoordinates(nbPoint, 1), pointCoordinates(nbPoint, 2), 'marker', '+', 'markersize',4, 'color', lineColor(round(nbPoint/2),:) );
            
            % If second point entered, draw line and load and display Vessel
            % diamater through frames
            if mod( nbPoint, 2) == 0
                
                % Draw the line and store the coordinates (all points)
                lineStart = [pointCoordinates(nbPoint-1,1) pointCoordinates(nbPoint,1)];
                lineEnd = [pointCoordinates(nbPoint-1,2) pointCoordinates(nbPoint,2)];
             
                %[ ~, nbLines]= size(drawnLines);
                nbLines = nbLines+1;
                drawnLines(nbLines) = line(lineStart, lineEnd, 'color', lineColor(round(nbPoint/2),:), 'LineStyle', '-');
                
                %legend(drawnLines, string(nbLines));
                
                 txt = string(nbLines);
                 
                 
                 % Add legend = number of line on the first or second point
                 if (lineStart(1) < lineStart(2))
                    xTxt = lineStart(1)-20;
                 else
                    xTxt = lineStart(1)+10;
                 end
                 t=text( xTxt, lineEnd(1), txt);
                 t.Color = lineColor(round(nbPoint/2),:);
                    
                 
                
                
                %%%%%%%%%%%%%%%%%%%%%%%%
                % When addind a line, set a Callbacks when clicking on the
                % line to be able to remove it
                %set( drawnLines(nbLines), 'ButtonDownFcn', @fn);
                %%%%%%%%%%%%%%%%%%%%%%%%%%
                
                
                
                
                
                hold off
                
                % Get the pixel associated to the line using Bresenham's
                % algorithm
                [pixelCoordinates(:,1) pixelCoordinates(:,2)] = bresenham( pointCoordinates(nbPoint-1,1), pointCoordinates(nbPoint-1,2), pointCoordinates(nbPoint,1), pointCoordinates(nbPoint,2) );
                
                % Same but for three lines
                pointCoordinatesLines = getCoordinatesMultiLines ( pointCoordinates(nbPoint-1,1), pointCoordinates(nbPoint-1,2), pointCoordinates(nbPoint,1), pointCoordinates(nbPoint,2));
                [pixelCoordinatesMult(1,:,1) pixelCoordinatesMult(1,:,2)] = bresenham( pointCoordinatesLines(1, 1), pointCoordinatesLines(1, 2), pointCoordinatesLines(2, 1), pointCoordinatesLines(2, 2) );
                [pixelCoordinatesMult(2,:,1) pixelCoordinatesMult(2,:,2)] = bresenham( pointCoordinatesLines(3, 1), pointCoordinatesLines(3, 2), pointCoordinatesLines(4, 1), pointCoordinatesLines(4, 2) );
                [pixelCoordinatesMult(3,:,1) pixelCoordinatesMult(3,:,2)] = bresenham( pointCoordinatesLines(5, 1), pointCoordinatesLines(5, 2), pointCoordinatesLines(6, 1), pointCoordinatesLines(6, 2) );
                                
                % Get the values associated to our line in the images
                [~, ~, nbImages] = size( Img);
                
                [nbValLine, ~] = size(pixelCoordinates);
                
                % Get the lines associated to the pixel of the line or of
                % the three lines
                for idImg=1:nbImages
                    tempImg = squeeze( Img(:, :, idImg));
                    
                    % Get the intensities associated to the pixel of the
                    % current line and save it in pixelVal
                    % ! Warning (x, y) inversed in image (vs line) !
                    iVal = sub2ind(size(tempImg), pixelCoordinates(:,2), pixelCoordinates(:,1));
                    pixelVal(nbLines, idImg, 1:nbValLine) = tempImg(iVal);
                    
                    % Same but for 3 lines
                    iValLine1 = sub2ind(size(tempImg), pixelCoordinatesMult(1,:,2), pixelCoordinatesMult(1,:,1));
                    iValLine2 = sub2ind(size(tempImg), pixelCoordinatesMult(2,:,2), pixelCoordinatesMult(2,:,1));
                    iValLine3 = sub2ind(size(tempImg), pixelCoordinatesMult(3,:,2), pixelCoordinatesMult(3,:,1));
                    pixelValMultiLines(1, nbLines, idImg, 1:nbValLine) = tempImg(iValLine1);
                    pixelValMultiLines(2, nbLines, idImg, 1:nbValLine) = tempImg(iValLine2);
                    pixelValMultiLines(3, nbLines, idImg, 1:nbValLine) = tempImg(iValLine3);
                   
                    clear iVal iValLine1 iValLine2 iValLine3 tempImg;
                end
                
                
                % Get the diamer of vessel in the current line (or 3
                % current lines)
                vesselDiam(nbLines, :) = updateVesselDiameterPerLine( pixelVal, nbLines );
                
                
                vesselDiamMultiLines(nbLines, :) = updateVesselDiameterPerLineMultiLines( pixelValMultiLines, nbLines, nbFramesForMean);
                              
                vesselDiamMeanFrames(nbLines, :) = updateVesselDiameterPerLine( pixelVal, nbLines, nbFramesForMean);
                
                % Display 2 figures = 1/ Graph line thickness=1px; 2/ Graph line thickness=3px (=3 parallel lines) 
                if figGraphMeanFrames == 0
                    %figGraph = figure('Name', 'Graphic: mean=one frame; line thickness: one pixel' ); 
                    %figGraphMultiLines = figure('Name', 'Graphic: mean=one frame; line thickness: three pixels' ); 
                    figGraphMeanFrames = figure( 'Name', 'Vessel diameter (mean four frames; line thickness: one pixel)', 'IntegerHandle', false ); 
                    figGraphMeanFramesChanges = figure( 'Name', 'Percentage of change', 'IntegerHandle', false ); 
                    figGraphMeanFramesMaxDilation = figure( 'Name', 'Slope of dilation between baseline and peak maximum', 'IntegerHandle', false);
                    screenSize = get(0,'ScreenSize');
                    
                    movegui(figGraphMeanFrames, [960 screenSize(4)-660 ]);
                    movegui(figGraphMeanFramesChanges, [960 screenSize(4)-1160 ]);
                    movegui(figGraphMeanFramesMaxDilation, [400 screenSize(4)-1160 ]);
                end
                
                %drawGraphsVesselDiam( figGraph, nbLines, vesselDiam );
                %drawGraphsVesselDiam( figGraphMultiLines, nbLines, vesselDiamMultiLines );
                drawGraphsVesselDiam( figGraphMeanFrames, nbLines, vesselDiamMeanFrames );
                %drawGraphsVesselDiam( figGraphMeanFramesChanges, nbLines, vesselDiamMeanFrames, true );
                
                
                % Get the peaks from the line and display the graph
                % associated in the graph of vessel diameter
                %tabPeaks( nbLines, :, :) = getPeaks( vesselDiam, nbLines, 10 ) ; 
                %drawPeakLineOnGraph( figGraph, nbLines, tabPeaks, vesselDiam );
                
                % Same for the peak of mean frames
                %tabPeaks = nan(20, 20, 5);
                %tabPeaks( nbLines, :, :) = getPeaks( vesselDiamMeanFrames, nbLines, 10 ) ; 
                %drawPeakLineOnGraph( figGraphMeanFrames, nbLines, tabPeaks, vesselDiamMeanFrames );
                
                
                % Get Peaks recursively (each peak calculation based on
                % baseline computed after previous peak (end peak + 10)
                %tabPeaks(nbLines, :, :) = getPeaksRecursive( vesselDiam, nbLines, nbFramesForBaseline );
                %drawPeakLineOnGraph( figGraph, nbLines, tabPeaks, vesselDiam );
                
                
                tabPeaksMeanFrames(nbLines, :, :) = getPeaksRecursive( vesselDiamMeanFrames, nbLines, nbFramesForBaseline );
                drawPeakLineOnGraph( figGraphMeanFrames, nbLines, tabPeaksMeanFrames, vesselDiamMeanFrames, false );
                %drawPeakLineOnGraph( figGraphMeanFramesChanges, nbLines, tabPeaksMeanFrames, vesselDiamMeanFrames, true );
                drawGraphVesselDilationMax(figGraphMeanFramesMaxDilation, nbLines, tabPeaksMeanFrames, vesselDiamMeanFrames, true );
                drawGraphsVesselDiamChange( figGraphMeanFramesChanges, nbLines, tabPeaksMeanFrames );
                a=1;
            end
               
                 
                
            
            
        end
        
        a=1;
        
    end

%% -=< Window and level mouse adjustment >=-
    function WinLevAdj(varargin)
        PosDiff = get(0,'PointerLocation') - InitialCoord;

        Win = Win + PosDiff(1) * WLAdjCoe * FineTuneC(get(ChBxhand,'Value')+1);
        LevV = LevV - PosDiff(2) * WLAdjCoe * FineTuneC(get(ChBxhand,'Value')+1);
        if (Win < 1)
            Win = 1;
        end

        [Rmin, Rmax] = WL2R(Win,LevV);
        caxis([Rmin, Rmax])
        set(lvalhand, 'String', sprintf('%6.0f',LevV));
        set(wvalhand, 'String', sprintf('%6.0f',Win));
        InitialCoord = get(0,'PointerLocation');
    end

%% -=< Window and level text adjustment >=-
    function WinLevChanged(varargin)

        LevV = str2double(get(lvalhand, 'string'));
        Win = str2double(get(wvalhand, 'string'));
        if (Win < 1)
            Win = 1;
        end

        [Rmin, Rmax] = WL2R(Win,LevV);
        caxis([Rmin, Rmax])
    end

%% -=< Window and level to range conversion >=-
    function [Rmn Rmx] = WL2R(W,L)
        Rmn = L - (W/2);
        Rmx = L + (W/2);
        if (Rmn >= Rmx)
            Rmx = Rmn + 1;
        end
    end

%% -=< Window and level auto adjustment callback function >=-
%     function AutoAdjust(object,eventdata)
%         Win = double(max(Img(:))-min(Img(:)));
%         Win (Win < 1) = 1;
%         LevV = double(min(Img(:)) + (Win/2));
%         [Rmin, Rmax] = WL2R(Win,LevV);
%         caxis([Rmin, Rmax])
%         set(lvalhand, 'String', sprintf('%6.0f',LevV));
%         set(wvalhand, 'String', sprintf('%6.0f',Win));
%     end


%% -=< Window and level auto adjustment callback function >=-
     function AutoAdjust(object,eventdata)
     end

    %%
    % Creation of xlsx file containing the vessel diameters for each line and
    % for each frame
    %
    function ExtractionVesselDiamater(object,eventdata)
        if nbLines ~= 0
            % Write vessel diamters for each points and each line
            matToWrite = [];
            
            o_filename = ['extraction_vessel_diameter_' datestr(now, 'yyyy-mm-dd_HH-MM-SS') '.xlsx'];
                    
            for i=1:nbLines
                if pixSizeX ~= 1
                    matToWrite( :, i) = vesselDiamMeanFrames(i, : ) * pixSizeX  * 1000000;
                else
                    matToWrite( :, i) = vesselDiamMeanFrames(i, : );
                end
                
            end

            writematrix( matToWrite(:,:), o_filename ); 
            
            fprintf( 'Vessel diameters (in µm) writen in file %s\n',  o_filename);
        
            
   
            
        else
            fprintf( 'No file has been created because no lines have been drawn.\n');
        end
        
        
        
        % Write information on peaks (mean baseline, max value, percentage of change and slope)
        peakInfo_filename = ['information_peak_' datestr(now, 'yyyy-mm-dd_HH-MM-SS') '.xlsx'];

        for i=1:nbLines
           if ~isnan(tabPeaksMeanFrames(i,1,1))
               unit = 1;
               if pixSizeX ~= 1
                    unit = pixSizeX * 1000000;
               end
               
               %matToWrite_peak(:,:) = tabPeaksMeanFrames(i,:,:);
               % Begining of peak
               matToWrite_peak(:,1) = (tabPeaksMeanFrames(i,:,2)-1) * framesInterval;
               % End of peak
               matToWrite_peak(:,2) = (tabPeaksMeanFrames(i,:,3)-1) * framesInterval;
               % Length of peak
               matToWrite_peak(:,3) = (tabPeaksMeanFrames(i,:,4)) * framesInterval;
               % Baseline peak values
               matToWrite_peak(:,4) = tabPeaksMeanFrames(i,:,1) * unit;
               % Max peak values
               matToWrite_peak(:,5) = tabPeaksMeanFrames(i,:,5)* unit ; 
               % Mean peak values
               matToWrite_peak(:,6) = tabPeaksMeanFrames(i,:,6) * unit;
               % percentage of change
               matToWrite_peak(:,7) = (tabPeaksMeanFrames(i,:,5)* unit - tabPeaksMeanFrames(i,:,1)* unit) ./ tabPeaksMeanFrames(i,:,1) * 100;
               % slope
               matToWrite_peak(:,8) = (tabPeaksMeanFrames(i,:,5)* unit- tabPeaksMeanFrames(i,:,1)* unit) ./ (tabPeaksMeanFrames(i,:,3) - (tabPeaksMeanFrames(i,:,2)-1));
           else
               matToWrite_peak(:,:)=NaN;
           end

         
           writematrix( matToWrite_peak(:,:), peakInfo_filename, 'Sheet', i );

           clear matToWrite_peak;

        end
        
        
        
    end
%%


%M -=< Play button callback function >=-
    function Play (hObj,event)
        PlayFlag = ~PlayFlag;
        if PlayFlag
            set(playhand, 'cdata', Pause_BG)
        else
            set(playhand, 'cdata', Play_BG)
        end 
        
        a = get(gca,'children');
        
        i=1;
        while ~strcmp( class(a(i)), 'matlab.graphics.primitive.Image')
            i= i+1;
        end
        
        fig = a(i);
        
        while PlayFlag
            S = S + 1;
            if (S > sno)
                S = 1;
            end
            set(shand,'Value',S);
            set(stxthand, 'String', sprintf('Slice# %d / %d',S, sno));
            
           
            % Update only the 3D Image
            data = get(gca,'children');
            imgPos = length(data);
            img = data(imgPos);
            %set(img, 'cdata',squeeze(Img(:,:,S,:)));
            
            set( fig,'cdata',squeeze(Img(:,:,S,:)));
            
            if figGraph ~= 0 & nbLines ~= 0
                % Draw the graph while displaying the images
                updateGraphsVesselDiam( figGraph, nbLines, S );
            end
            if figGraphMeanFrames ~= 0 & nbLines ~= 0
                % Draw the graph while displaying the images
                updateGraphsVesselDiam( figGraphMeanFrames, nbLines, S, vesselDiamMeanFrames );
            end
            if figGraphMultiLines ~= 0 & nbLines ~= 0
                % Draw the graph while displaying the images
                updateGraphsVesselDiam( figGraphMultiLines, nbLines, S );
            end
            %if figGraphMeanFramesChanges ~= 0 & nbLines ~= 0
            %   % Draw the graph while displaying the images
            %   updateGraphsVesselDiam( figGraphMeanFramesChanges, nbLines, S, vesselDiamMeanFrames, true );
            %end 
            
            pause(Tinterv/1000);
        end
        
        % When the play button is pressed again, redraw the whole graph
        if figGraph ~= 0 & nbLines ~= 0
            clf(figGraph);
            drawGraphsVesselDiam( figGraph, nbLines );
        end
        if figGraphMeanFrames ~= 0 & nbLines ~= 0
            clf(figGraphMeanFrames);
            drawGraphsVesselDiam( figGraphMeanFrames, nbLines, vesselDiamMeanFrames );
            drawPeakLineOnGraph( figGraphMeanFrames, nbLines, tabPeaksMeanFrames, vesselDiamMeanFrames, false );
        end
        if figGraphMultiLines ~= 0 & nbLines ~= 0
            clf(figGraphMultiLines);
            drawGraphsVesselDiam( figGraphMultiLines, nbLines );
        end
        %if figGraphMeanFramesChanges ~= 0 & nbLines ~= 0
        %    %drawGraphsVesselDiam( figGraphMeanFramesChanges, nbLines, true );
        %    clf(figGraphMeanFramesChanges);
        %    drawGraphsVesselDiam( figGraphMeanFramesChanges, nbLines, vesselDiamMeanFrames, true );
        %    drawPeakLineOnGraph( figGraphMeanFramesChanges, nbLines, tabPeaksMeanFrames, vesselDiamMeanFrames, true );
        %end
        
    end

%% -=< Time interval adjustment callback function>=-
    function TimeChanged(varargin)
        Tinterv = str2double(get(timehand, 'string'));
    end
%%

%% -=< Get the diamter of a vessel based on a table of intensities>=-
% Pixel val: 3D tables with nbLines, nb images, nbVoxels
%     function vessel_diam = getVesselDiameterPerLine( pixelVal, nbLines)
%         %pixelVal(nbLines, idImg, 1:nbValLine) 
%         [~, nbImg, ~] = size(vessel_diam);
%         vessel_diam = nan(nbLines, nbImg);
%         % 
%         perc_evol_thresh = .10;
%         
%         for i=1:nbLines
%             for j=1:nbImg
%             
%                 currLine = pixelVal(i, j, :);
%                 nbVal = nnz(~isnan(currLine));
%                 evol = currLine(2:nbVal) - currLine(1:nbVal-1);
%                 
%                 threshold = max(evol) * perc_evol_thresh;
%                 
%                 vessel_diam(i, j) = sum( evol > threshold)
%                 
%                 clear curLine nbVal evol threshold;
%             
%             end
%         end
%     end
%%

%% -=< Update the diamter of a vessel based on a table of intensities for a defined line>=-
% Version simple line (thickness=1 pixel)
% @input pixelVal: 3D tables with number of lines in total, nb
% images, number of voxels in the line
% @input num_line: number of the line to treat
% @output vessel_diam: 2D table with the diameter of each line in each
% image
function vessel_diam = updateVesselDiameterPerLine( pixelVal, num_line, numberFramesMean )
        
        % if numberFramesMean not defined, but a default value of 1
         if ~exist('numberFramesMean','var')
             numberFramesMean = 1;
         end

        % Get number of images
        [~, nbImg, ~] = size(pixelVal);
        
        % Thresholding (only useful for non binary images)
        % = threshold intensities to 10% of the maximum value in the line
        perc_evol_thresh = .1;
        
        % For output
        vessel_diam = nan(1, nbImages);
        
        % Get the diameter for each images
        for j=1:nbImg
            
            %Get the intensities values for each lines and each point of
            %the  line
            currLine = pixelVal(num_line, j, :);
            
            % Remove the NaN values
            nbVal = nnz(~isnan(currLine));
            
            % Binarization of the image with threshold defined below
            normCurrLine = currLine(1:nbVal) > (max(currLine(1:nbVal))* perc_evol_thresh);
          
            % Compute the vessel diameter by summing the number of 1
            % (=vessel) in the current line
            vessel_diam(1, j) = sum( normCurrLine );

            clear curLine nbVal normCurrLine;

        end
        
        % If activated, compute the values as the mean of multiple frames
        % (number defined in third parameter
        % Of note, the last 'numberFramesMean'th have the same value as
        % usual (no modification for these values)
        if numberFramesMean > 1
            
            for j=1:(nbImg - numberFramesMean + 1)
                vessel_diam(1, j) = mean( vessel_diam(1, j:(j+numberFramesMean-1)) );
                
            end
            
        end
        
end
%%


%% -=< Update the diamter of a vessel based on a table of intensities for a defined line>=-
% Version MultiLines (get the diameter in the 2 lines around the drawn
% line)
% @input pixelVal: 4D tables with 3 lines, number of lines in total, nb
% images, number of voxels in the line
% @input num_line: number of the line to treat
% @output vessel_diam: 2D table with the diameter of each line
function vessel_diam = updateVesselDiameterPerLineMultiLines( pixelVal, num_line, numberFramesMean )
        
        % if numberFramesMean not defined, but a default value of 1
        if ~exist('numberFramesMean','var')
            numberFramesMean = 1;
        end
    
    
        % Get the number of images
        [~, ~, nbImg, ~] = size(pixelVal);
        
        % Thresholding (only useful for non binary images)
        % = threshold intensities to 10% of the maximum value in the line
        perc_evol_thresh = .1;
        
        % For output
        vessel_diam = nan(1, nbImages);
        
        % Get the diameter for each images
        for j=1:nbImg
            
            %Get the intensities values for each lines and each point of
            %the  line
            currLine = pixelVal(1, num_line, j, :);
            currLine2 = pixelVal(2, num_line, j, :);
            currLine3 = pixelVal(3, num_line, j, :);
            
            % Remove the NaN values
            nbVal = nnz(~isnan(currLine));
            nbVal2 = nnz(~isnan(currLine2));
            nbVal3 = nnz(~isnan(currLine3));
            
            % Binarization of the image with threshold defined below
            normCurrLine = currLine(1:nbVal) > (max(currLine(1:nbVal))* perc_evol_thresh);
            normCurrLine2 = currLine2(1:nbVal2) > (max(currLine2(1:nbVal2))* perc_evol_thresh);
            normCurrLine3 = currLine3(1:nbVal3) > (max(currLine3(1:nbVal3))* perc_evol_thresh);
          
            % Compute the vessel diameter by summing the number of 1
            % (=vessel) in the three lines and division by 3
            vessel_diam(1, j) = (sum( normCurrLine )+ sum(normCurrLine2) + sum(normCurrLine3))/3;

            clear curLine currLine2 currLine3 nbVal nbVal2 nbVal3 normCurrLine normCurrLine2 normCurrLine3;

        end
        
        % If activated, compute the values as the mean of multiple frames
        % (number defined in third parameter
        % Of note, the last 'numberFramesMean'th have the same value as
        % usual (no modification for these values)
        if numberFramesMean > 1
            
            for j=1:(nbImg - numberFramesMean + 1)
                vessel_diam(1, j) = mean( vessel_diam(1, j:j+numberFramesMean-1) );
                
            end
            
        end
        
        
end
%%


%% -=< Draw all graphs associated to the drawn lines (redraw the previous ones); >=-
% @input:   figGraph: figure where to draw the graph
%           nbLines: number of lines to draw
function drawGraphsVesselDiam( figGraph, nbLines, vessel_diam, normalisation )
    yLabelText = '';
    
    if ~exist('normalisation', 'var')
        normalisation = false;
        yLabelText = 'Vessel diameter (µm)';
    end
    
    vessel_diam_to_draw = vessel_diam;
    
    if normalisation
        yLabelText = 'Normalized vessel diameter (%)';
        for i=1:nbLines
            
            maxDiam = max(vessel_diam( i, :));
            minDiam = min(vessel_diam( i, :));
            
            vessel_diam_to_draw( i, :) = ( vessel_diam(i,:) - minDiam ) / (maxDiam - minDiam) * 100;
            
        end
    end
    
    
    xval = linspace( 0, sno * framesInterval - framesInterval, sno );
    
    
    % Focus on the figure
    figure(figGraph);
    hold on;
    % Draw the graph, with for each line, the same color of Point/Line in
    % the image
    %plot( vessel_diam(1, :) * pixSizeX * 1000000, 'color', lineColor(1, :));
    
    
    for i=1:nbLines
        if normalisation
            plot( xval, vessel_diam_to_draw(i, :), 'color', lineColor(i, :), 'LineWidth', 1);
        else
            plot( xval, vessel_diam_to_draw(i, :) * pixSizeX  * 1000000, 'color', lineColor(i, :), 'LineWidth', 1);
        end
    end
    
    
    xlabel( 'time (s)' );
    ylabel( yLabelText );
   
    
    hold off;

end
%%




%% Draw
function drawGraphsVesselDiamChange( figGraph, nbLines, tabPeaks )
    yLabelText = '% of change';
       
    linesToDraw = zeros(nbLines, nbImages);
    
    i = nbLines;

    prevPeakEnd = 0;

    % Prepare the line to draw: 
    % same values (mean) for baselines
    % same values (mean or max) for peaks
    for i=1:nbLines
       
        prevPeakEnd = 0;
        j = 1;
        numPeaks(i) = 0;
        while( ~isnan(tabPeaks(i, j, 1)))

            baseline_mean = tabPeaks( i, j, 1 );
            peak_start = tabPeaks( i, j, 2 ) ;
            peak_end = tabPeaks( i, j, 3 );
            peak_length = tabPeaks( i, j, 4 );
            max_peak = tabPeaks( i, j, 5 );
            mean_peak = tabPeaks( i, j, 6 );

            if( j == 1 )
                linesToDraw( i, 1:nbImages ) = 0;
            else
                linesToDraw(i, prevPeakEnd+1:nbImages) = 0;
            end

            linesToDraw( i, peak_start:peak_end ) =  ((max_peak* pixSizeX  * 1000000-baseline_mean* pixSizeX  * 1000000)/(baseline_mean* pixSizeX  * 1000000)* 100) ;

            numPeaks(i) = numPeaks(i) + 1;
            j = j + 1;
            prevPeakEnd = peak_end;
        end
    end
    
    
%     for i=1:nbLines
% 
%         maxDiam = max(vessel_diam( i, :));
%         minDiam = min(vessel_diam( i, :));
% 
%         vessel_diam_to_draw( i, :) = ( vessel_diam(i,:) - minDiam ) / (maxDiam - minDiam) * 100;
% 
%     end
    
    
    xval = linspace( 0, sno * framesInterval - framesInterval, sno );
    
    % Focus on the figure
    figure(figGraph);
    hold on;
    % Draw the graph, with for each line, the same color of Point/Line in
    % the image
    %plot( vessel_diam(1, :) * pixSizeX * 1000000, 'color', lineColor(1, :));
    
    
    for i=1:nbLines
        if numPeaks(i) ~= 0
            plot( xval, linesToDraw(i, :) , 'color', lineColor(i, :), 'LineWidth', 1);
        end
    end
        
    xlabel( 'time (s)' );
    ylabel( yLabelText );
       
    hold off;

end

%%



%% -=< Draw all graphs associated to the drawn lines (redraw the previous ones); >=-
% @input:   figGraph: figure where to draw the graph
%           nbLines: number of lines to draw
function updateGraphsVesselDiam( figGraph, nbLines, timepoint, vessel_diam, normalisation )
    
    
    if ~exist( 'normalisation', 'var' )
        normalisation = false;
        yLabelText = 'Vessel diameter (µm)';
    end
    
    xval = linspace( 0, timepoint * framesInterval - framesInterval, timepoint );
    vessel_diam_to_draw = vessel_diam;
    
    if normalisation
        yLabelText = 'Normalized vessel diameter (%)';
        for i=1:nbLines
            
            maxDiam = max(vessel_diam_to_draw( i, :));
            minDiam = min(vessel_diam_to_draw( i, :));
            
            vessel_diam_to_draw( i, :) = ( vessel_diam_to_draw(i,:) - minDiam ) / (maxDiam - minDiam) * 100;
            
        end
    end
    
    % Focus on the figure   
    figure(figGraph);
    
    % Draw the graph, with for each line, the same color of Point/Line in
    % the image
    
    if normalisation
        plot(xval, vessel_diam_to_draw(1, 1:timepoint), 'color', lineColor(1, :), 'LineWidth', 1);
        hold on;
        for i=2:nbLines
            plot(xval, vessel_diam_to_draw(i, 1:timepoint), 'color', lineColor(i, :), 'LineWidth', 1);
        end
    
    else
        plot(xval, vessel_diam_to_draw(1, 1:timepoint) * pixSizeX  * 1000000, 'color', lineColor(1, :), 'LineWidth', 1);
        hold on;
        for i=2:nbLines
            plot(xval, vessel_diam_to_draw(i, 1:timepoint)* pixSizeX * 1000000, 'color', lineColor(i, :), 'LineWidth', 1);
        end
    end
    
    %plot(vesselDiam(1, 1:timepoint)* pixSizeX * 1000000, 'color', lineColor(1, :));
    
    
    
   
    
    if nbLines == 1
        xlabel( 'frames' );
        ylabel( yLabelText );
    end
    
    
    hold off;

end


%%
%% Get color table with "random" colors (based on Hsv color lut)
% (not red, orange-red, orange, ... but more like red, blue, green, orange, ...)
    function lineColor2 = getHsvColors( )
        lineColor = hsv( 21  );
        tab=[ 1	6 11 15 21 2 7 13 5 16 20 10 17 14 9 3 19 8 12 4 18] ;
        lineColor2=zeros(21,3);
        for i = 1:21
            lineColor2(i,1:3) = lineColor(tab(i),1:3);
        end
    end
%%

    %%
    % When drawing a line with a thickness of 3px, this function allows to
    % get all the pixels of the begining and end of the lines
    % @inputs: starting and ending points
    % @output: 3 times start/end points for each 3 lines
    %
    function coordinatesLines = getCoordinatesMultiLines( xStart, yStart, xEnd, yEnd )
       
        x1 = xStart; y1 = yStart; 
        x2 = xEnd; y2 = yEnd;        
        
        if( x1 == x2 )
            x3 = x1 - 1; y3 = y1;
            x4 = x2 - 1; y4 = y2; 
            x5 = x1 + 1; y5 = y1;
            x6 = x2 + 1; y6 = y2;
        end
        
        slope = (y2 - y1) / (x2 - x1);
            
        if slope == 0
            x3 = x1; y3 = y1 - 1;
            x4 = x2; y4 = y2 - 1; 
            x5 = x1; y5 = y1 + 1;
            x6 = x2; y6 = y2 + 1;
        elseif slope < 0
            x3 = x1 + 1; y3 = y1 - 1;
            x4 = x2 + 1; y4 = y2 - 1;
            x5 = x1 - 1; y5 = y1 + 1;
            x6 = x2 - 1; y6 = y2 + 1;            
        elseif slope > 0
            x3 = x1 - 1; y3 = y1 - 1;
            x4 = x2 - 1; y4 = y2 - 1;
            x5 = x1 + 1; y5 = y1 + 1;
            x6 = x2 + 1; y6 = y2 + 1;   
        end
        
        coordinatesLines(1,:)=[x1 y1];
        coordinatesLines(2,:)=[x2 y2];
        coordinatesLines(3,:)=[x3 y3];
        coordinatesLines(4,:)=[x4 y4];
        coordinatesLines(5,:)=[x5 y5];
        coordinatesLines(6,:)=[x6 y6];
        
    end

% %%
% % Old function to get the peaks
% %
%     function tab_peaks = getPeaks( vessel_diam, num_line, nbValForMean )
%         
%         minFramesForPeak = nbFramesMinForPeak;
%         
%         %vesselDiam = nan(20, nbImages);
%         
%         [~, nbImages] = size( vessel_diam );
%         
%         % Create structure with beginning, end and size of each peak for
%         % each lines
%         % table of structure with max 20 lines and max 20 peaks
%         tab_peaks = nan(20, 6); %repmat(st, 20, 20);
%         %clear st;
%         
%         % Percentage of baseline mean above which a change is detected
%         threshold = thresholdChangeDectection/100;
%         
%         baseline_mean = mean( vessel_diam(num_line, 1:nbValForMean ));
%         threshold_bl = baseline_mean + baseline_mean * threshold;
%         peak_num = 0;
% 
%         peak_length=0;
%         for j = 1:nbImages   
%             % Check for vasodilation (>threshold) or vasoconstriction
%             % (<threshold)
%             if vessel_diam( num_line, j ) > threshold_bl | vessel_diam( num_line, j ) < threshold_bl
%                 if peak_length == 0
%                     peak_start = j;
% 
%                 end
%                 peak_length = peak_length + 1;
% 
% 
%             else
%                  % A peak is defined by at least 20 frames > baseline
%                 if peak_length > minFramesForPeak;
%                     peak_end = peak_start + peak_length - 1 ;
%                     peak_num = peak_num + 1;
%                     tab_peaks( peak_num, 1 ) = baseline_mean;
%                     tab_peaks( peak_num, 2 ) = peak_start;
%                     tab_peaks( peak_num, 3 ) = peak_end;
%                     tab_peaks( peak_num, 4 ) = peak_length;
%                     tab_peaks( peak_num, 5 ) = max( vessel_diam( num_line, peak_start:peak_end-1 ));
%                     tab_peaks( peak_num, 6 ) = mean( vessel_diam( num_line, peak_start:peak_end-1 ));
%                 end
%                 peak_length = 0;
%             end
% 
%         end
% 
%         fprintf( '%d peaks detected for line %d (baseline = %d first frames; percentage of change = %.3f).\n', peak_num, num_line, nbValForMean, threshold );
%        
%     end
% %%

%%
% Get the peak recursively 
% At the end, return a table containing all the peaks such us:
% tab(1)=baseline value (mean); tab(2)=frame of the peak start;
% tab(3)=frame of the peak end; tab(4)=frame of the peak length
% tab(5)=max value of the peak; tab(6)=mean value of the peak
%
function tab_peaks = getPeaksRecursive( vessel_diam, num_line, nbValForMean, startingPoint, tab_peaks, nbPeaks )
    
    if ~exist('startingPoint', 'var')
        startingPoint = 1;
    end
    if ~exist('tab_peaks', 'var')
        tab_peaks = nan(20, 6);
    end
    
    if  ~exist('nbPeaks', 'var')
       peak_num = 0;
    else
        peak_num = nbPeaks;
    end
    
    minFramesForPeak = nbFramesMinForPeak;
        
    [~, nbImages] = size( vessel_diam );
    if startingPoint + minFramesForPeak > nbImages
        return;        
    end    
   
    % Percentage of baseline mean above which a change is detected
    threshold = thresholdChangeDectection/100;

    baseline_mean = mean( vessel_diam(num_line, startingPoint:startingPoint + nbValForMean-1 ));
    threshold_bl = baseline_mean + baseline_mean * threshold;
    %peak_num = 0;

    peak_length=0;
    %while j < nbImages

     for j = (startingPoint+nbValForMean-1):nbImages   
         % Check for vasodilation (>threshold) or vasoconstriction
         % (<threshold)         
        if vessel_diam( num_line, j ) > threshold_bl  & j < nbImages   %| vessel_diam( num_line, j ) < threshold_bl
            if peak_length == 0
                peak_start = j;

            end
            peak_length = peak_length + 1;


        else
           
           % if j+nbErrors > nbImages
           %     checkErrors = nbImages
           % else
           %     checkErrors = j+nbErrors;
           % end
           % for k=j:checkErrors
           %     if
         
             % A peak is defined by at least minFramesForPeak frames > baseline
            if peak_length > minFramesForPeak
                if peak_start + peak_length == nbImages
                    peak_end = nbImages;
                else
                    peak_end = peak_start + peak_length - 1;
                end
                peak_num = peak_num + 1;
                tab_peaks( peak_num, 1 ) = baseline_mean;
                tab_peaks( peak_num, 2 ) = peak_start;
                tab_peaks( peak_num, 3 ) = peak_end;
                tab_peaks( peak_num, 4 ) = peak_length;
                tab_peaks( peak_num, 5 ) = max( vessel_diam( num_line, peak_start:peak_end-1 ));
                tab_peaks( peak_num, 6 ) = mean( vessel_diam( num_line, peak_start:peak_end-1 ));
                fprintf( 'peak #%d detected for line %d (baseline = %d first frames; percentage of change = %.1f).\n', peak_num, num_line, nbValForMean, threshold*100 );
                startingPoint = peak_end + discardedFramesForNewBaseline;
               
                tab_peaks(:, :) = getPeaksRecursive( vessel_diam, num_line, nbValForMean, startingPoint, tab_peaks, peak_num );
                
                return;
           end
           peak_length = 0;
        end

     end

            
end
%%
    
    
    
%%
% Draw the line with the peaks
% For each peak and baseline values, the mean of the vessel diameters is
% displayed
% Inputs:   - figGraph = matlab figure containing the graph
%           - nbLines = number of lines to draw
%           - tabPeaks = table containing the peaks with information on
%           baseline value, the first frame, the last frame, the length of
%           the peak and max and mean values of the peak
%           - normalisation = optional, if we want to normalise the values
%           from 0 to 100 (=percentage of change)
%           - redraw: optional, boolean: if true, clean the figure and
%           redraw everyting
    function drawPeakLineOnGraph ( figGraph, nbLines, tabPeaks, vesselDiam, normalisation, redraw )
        
        if ~exist( 'redraw', 'var' )
            redraw = false;
        end
        
        
        % Default normalisation parameter (=no normalisation)
        if ~exist( 'normalisation', 'var' )
            normalisation = false;
        end
        
        % Get focus on the figure
        figure( figGraph );
        
        if redraw
            clf(figGraph);
        end
        % Enable to draw without removing what is already drawn
        hold on;
        
        % Initialisation variable
        numPeaks = 0;
        [~, ~, nbImages] = size( Img);
        
        linesToDraw = zeros(nbLines, nbImages);
        i = nbLines;

        prevPeakEnd = 0;

        % Prepare the line to draw: 
        % same values (mean) for baselines
        % same values (mean or max) for peaks
        for i=1:nbLines
            prevPeakEnd = 0;
            j = 1;
            numPeaks = 0;
            while( ~isnan(tabPeaks(i, j, 1)))

                baseline_mean = tabPeaks( i, j, 1 );
                peak_start = tabPeaks( i, j, 2 ) ;
                peak_end = tabPeaks( i, j, 3 );
                peak_length = tabPeaks( i, j, 4 );
                max_peak = tabPeaks( i, j, 5 );
                mean_peak = tabPeaks( i, j, 6 );

                if( j == 1 )
                    linesToDraw( i, 1:nbImages ) = baseline_mean;
                else
                    linesToDraw(i, prevPeakEnd+1:nbImages) = baseline_mean;
                end

                linesToDraw( i, peak_start:peak_end ) = max_peak;

                numPeaks = numPeaks + 1;
                j = j + 1;
                prevPeakEnd = peak_end;
            end

            % Perform the normalisation as
            % y = ( x - min(line) ) / ( max(line) - min(line) ) * 100
            if normalisation
                %maxVal = max(linesToDraw(i,:));
                %minVal = min(linesToDraw(i,:));
                maxVal = max( vesselDiam(i, :));
                minVal = min( vesselDiam(i, :));
                linesToDraw(i, :) = (linesToDraw(i, :) - minVal ) / ( maxVal - minVal ) * 100;
            end

            xval = linspace( 0, sno * framesInterval - framesInterval, sno );

            if numPeaks ~= 0
                % Draw the line with the true values (=numbers of voxels
                % calculated * pixSizeX)
                if normalisation
                    plot( xval, linesToDraw(i, :), 'color', lineColor(i,:), 'LineWidth', 1 );
                else
                    plot( xval, linesToDraw(i, :) * pixSizeX * 1000000, 'color', lineColor(i,:) , 'LineWidth', 1);
                end
                
            end

           % end



    %         % Draw the graph, with for each line, the same color of Point/Line in
    %         % the image
    %         plot( vessel_diam(1, :) * pixSizeX * 1000000, 'color', lineColor(1, :));
    %         hold on;
    % 
    %         
    %         
    %         for i=2:nbLines
    %             plot(vessel_diam(i, :) * pixSizeX  * 1000000, 'color', lineColor(i, :));
    %         end
    
    
        end
        
        hold off;
    
    end

    %%
    % Draw the graph with the kinetics of the peaks
    % @input: figGraph: figure where to draw the graphs
    %           nbLines: number of lines with peaks
    %           tabPeaks: table containing the information on the peaks (6
    %           columuns)
    %           vesselDiam: table containing all the information on the
    %           vessel diameters for all lines
    %           normalisation = (optional) to normalise the value to
    %           display
    %           redraw = (optional) to redraw the graph
    %
    function drawGraphVesselDilationMax( figGraph, nbLines, tabPeaks, vesselDiam, normalisation, redraw )
        
        if ~exist( 'redraw', 'var' )
            redraw = false;
        end
        
        
        % Default normalisation parameter (=no normalisation)
        if ~exist( 'normalisation', 'var' )
            normalisation = false;
        end
        
        % Get focus on the figure
        figure( figGraph );
        
        if redraw
            clf(figGraph);
        end
        % Enable to draw without removing what is already drawn
        hold on;
        
        xval = linspace( 0, sno * framesInterval - framesInterval, sno );
        
        for i=1:nbLines
           
            prevPeakEnd = 0;
            j = 1;
            numPeaks = 0;
            while( ~isnan(tabPeaks(i, j, 1)))

                baseline_mean = tabPeaks( i, j, 1 );
                peak_start = tabPeaks( i, j, 2 ) ;
                peak_end = tabPeaks( i, j, 3 );
                peak_length = tabPeaks( i, j, 4 );
                max_peak = tabPeaks( i, j, 5 );
                mean_peak = tabPeaks( i, j, 6 );

                if( j == 1 )
                    linesToDraw( i, 1:nbImages ) = baseline_mean;
                else
                    linesToDraw(i, prevPeakEnd+1:nbImages) = baseline_mean;
                end

                linesToDraw( i, peak_start:peak_end ) = max_peak;
                
                
                %Draw the slope between the frame before peak start and
                %peak max
                k = peak_start; 
                %[~, peak_max_pos] = max( linesToDraw(peak_start:peak_end));
                while k < peak_end
                    if vesselDiam(i, k) == max_peak 
                        peak_max_pos = k; 
                        break; 
                    end
                    k = k + 1;
                end
                
                slope = (max_peak - baseline_mean) / ( peak_max_pos - (peak_start - 1) );
                
                if i == nbLines
                    fprintf('Line #%d // Peak #%d: slope from baseline to max = %.3f\n', i, numPeaks+1, slope);
                end
                
                val = 1;
                
                for pos = peak_start-1:peak_max_pos-1
                    linesToDraw(i, pos) = baseline_mean + val * slope;
                    val = val + 1;
                end
                
                
                if normalisation
                    linesToDraw(i, prevPeakEnd+1:peak_end) = (linesToDraw(i, prevPeakEnd+1:peak_end) - baseline_mean ) / ( max_peak - baseline_mean ) * 100;
                end
                
                
                numPeaks = numPeaks + 1;
                j = j + 1;
                prevPeakEnd = peak_end;
                
                
                
            end
            
            
       
        
        
        
        
        
            if numPeaks ~= 0

                % Draw the line with the true values (=numbers of voxels
                % calculated * pixSizeX)
                prevPeakEnd = 0;
                for j=1:numPeaks
                    if j == 1

                        if normalisation
                            plot( [j:tabPeaks( i, j, 3)]*framesInterval, linesToDraw(i, 1:tabPeaks( i, j, 3 )) , 'color', lineColor(i,:) , 'LineWidth', 1);
                        else
                            plot( [j:tabPeaks( i, j, 3)]*framesInterval, linesToDraw(i, 1:tabPeaks( i, j, 3 )) * pixSizeX * 1000000, 'color', lineColor(i,:) , 'LineWidth', 1);
                        end

                    else
                        if normalisation
                            plot( [prevPeakEnd+10:tabPeaks( i, j, 3)]*framesInterval, linesToDraw(i, prevPeakEnd+10:tabPeaks( i, j, 3)) , 'color', lineColor(i,:) , 'LineWidth', 1);
                        else
                            plot( [prevPeakEnd+10:tabPeaks( i, j, 3)]*framesInterval, linesToDraw(i, prevPeakEnd+10:tabPeaks( i, j, 3)) * pixSizeX * 1000000, 'color', lineColor(i,:) , 'LineWidth', 1);                        
                        end

                    end
                    prevPeakEnd = tabPeaks( i, j, 3);

                end
            end
        end
        
        % Legend of axes
        xlabel( 'time (s)' );
               
        if normalisation
            ylabel( 'Normalized vessel diameter (%)' );
        else
            ylabel( 'Vessel diameter (µm)' );
        end
        
        hold off
    end

%%
%%
%     function redrawAllPeakLineOnGraph ( figGraph, nbLines, tabPeaks, vesselDiam, normalisation )
%         % Check if optional parameter 'normalisation' is entered
%         if ~exist( 'normalisation', 'var' )
%            normalisation = false;
%         end
%         
%         % Remove already drawn object
%         clear(figure);
%         
%         % Redraw all lines
%         for i = 1:nbLines
%            drawPeakLineOnGraph( figGraph, i, tabPeaks, vesselDiam, normalisation ); 
%         end
%     end
%%
end
% -=< Maysam Shahedi (mshahedi@gmail.com), October 29, 2018>=-