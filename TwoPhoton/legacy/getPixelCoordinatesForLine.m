% Get the list of coordinates (in pixel) for a line
    function pixelCoordinates = getPixelCoordinatesForLine( x1, y1, x2, y2 )
        % slope calculation
        slope = (y2 - y1) / (x2 - y1);
        
        nbVal = round(x2) - round(x1) + 1;
        xval = linspace( round(x1), round(x2), nbVal);
        
        pixelCoordinates = zeros(nbVal, 2);
        
        pixelCoordinates(:,1) = xval;
        pixelCoordinates(:, 2) = round(xval * slope + x1); 
     
    end