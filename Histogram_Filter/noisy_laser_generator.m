function noisy_z = noisy_laser_generator(real_pose,map,sigma_z_real)
% genera i dati dei laser "reali"
beacon_number = size(map,1);
real_pose = real_pose(1:2);
% vecnorm restituisce la norma delle colonne, ma noi vogliamo le righe
% quindi traspongo
clear_z = vecnorm(map' - real_pose');
noisy_z = clear_z + normrnd(0,sqrt(sigma_z_real),1,beacon_number);
end

