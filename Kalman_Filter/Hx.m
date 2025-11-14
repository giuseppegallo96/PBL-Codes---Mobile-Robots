function [Hx] = Hx(pose,map)
    x = pose(1);
    y = pose(2);
    nr_beacons = size(map, 1);
    Hx = zeros(nr_beacons, 3);
    
    for i=1:nr_beacons
        mx = map(i, 1);
        my = map(i, 2);
        Hx(i, :) = [-(mx - x)/((mx - x)^2 + (my - y)^2)^(1/2), -(my - y)/((mx - x)^2 + (my - y)^2)^(1/2), 0];
    end
end

