

% wind turbine data intake
windTurbineTable = readtable("WINDTURBINE_FILENAME");
r_hub = windTurbineTable(:,1);
r_MTG = windTurbineTable(:,2);
chord = windTurbineTable(:,3);
twist = windTurbineTable(:,4);
airfoilType = windTurbineTable(:,5);

% airfoil geometry read
DU96W_180_Geom = readmatrix("filename");
DU93W_210_Geom = readmatrix("filename");
DU91W2_250_Geom = readmatrix("filename");
DU97W_300_Geom = readmatrix("filename");

% loop to find thickness at each radial coord
% will have to decide if we want to interpolate for better
% accuracy or only use intervals of radial coords given in
% the wind turbine blade appendix
for i = 1:n
    % a switch used to find thickness depending on i (r - coordinate)
    switch airfoilType(i)
        case airfoilType(i) == "circle"
            thickness(i) = chord(i);
        case airfoilType(i) == "DU 97-W-300"
            scaledGeom = chord(i) * DU97W_300_Geom;
            thickness(i) = max(scaledGeom(:,2))-min(scaledGeom(:,2));
        case airfoilType(i) == "DU 91-W2-250"
            scaledGeom = chord(i) * DU91W2_250_Geom;
            thickness(i) = max(scaledGeom(:,2)) - min(scaledGeom(:,2));
        case airfoilType(i) == "DU 93-W-210"
            scaledGeom = chord(i) * DU93W_210_Geom;
            thickness(i) = max(scaledGeom(:,2)) - min(scaledGeom(:,2));
        case airfoilType(i) == "DU 96-W-180"
            scaledGeom = chord(i) * DU96W_180_Geom;
            thickness(i) = max(scaledGeom(:,2)) - min(scaledGeom(:,2));     
    end
    
end

% now integrate along r using thickness

areaProjection = trapz("r_FIXME",thickness);
totalArea = areaProjection * n_blades;

% now we have AREA, time to find DRAG

% drag coefficient is known given AoA