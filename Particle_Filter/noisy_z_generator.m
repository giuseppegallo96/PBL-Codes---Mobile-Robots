function noisy_z = noisy_z_generator(actual_pose, beacon_position, variance)
    % Funzione che genera misure rumorose a partire dalla posizione del
    % robot e dalla mappa
    actual_pose = actual_pose(1,1:2)'
    real_z = vecnorm(actual_pose-beacon_position) % vecnorm ci da la norma di ogni colonna, ovvero la distanza da ogni beacon
    % Si ipotizza rumore gaussiano additivo 
    noisy_z = real_z + sample_normal_distribution(variance);
end