function real_z = laser_simulator(pose,map,sigma_z_real)
% Questa funzione simula il comportamento del laser del robot
% Restituisce un vettore riga con le distanze dai beacon

% Estraggo il n° di beacons
beacon_number = size(map,1);
% estraggo la posa (x,y)
pose = pose(1:2);
% calcolo la distanza fra il robot e i beacon
ideal_z = vecnorm(pose' - map');
% aggiungo il rumore gaussiano
real_z = ideal_z + sigma_z_real * normrnd(0,sqrt(sigma_z_real),1,beacon_number);

end

