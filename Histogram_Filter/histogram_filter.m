clear;
close all;
clc;

ENDTIME = 200;

alphareal = [0.001 0.001 0.0005 0.0005 0.01 0.01];
alphasim = 100*ones(6,1);

% mappa
map = [10 10; 34 90; 88 15];

% posa reale
realpose = [80 40 2/3*pi];

% matrice per salvare l'evoluzione delle pose
realposes = zeros(ENDTIME,3);
estimatedposes = zeros(ENDTIME,3);

% distribuzione iniziale uniforme per tutte le possibili pose
initial_poses_distribution = distribution_init([0 120],[0 100],[0 2*pi],10);
% la belief iniziale è una distribuzione uniforme
bel = initial_poses_distribution (:,4);
% estraggo le pose escludendo le loro probabilità
poses = initial_poses_distribution (:,1:3);


for t = 1:ENDTIME
    % Inizializzo la prior
    bel_pred = zeros(size(bel,1),1);
    % Comandi di moto
    u = [0.4*sqrt(t) + 0.4,0.01];
    % Salvo la posa reale corrente
    realposes(t,:) = realpose;
    % Aggiorna la posa reale con modello di moto deterministico
    realpose = perform_motion_model(realpose,u,alphareal);
    % Generazione dei valori di z
    z = noisy_laser_generator(realpose,map,0.01);
    % Previsione con motion model
    for state = 1:size(poses,1)
        for prev_state = 1:size(poses,1)
            bel_pred(state,:) =  bel_pred(state,:) + bel(prev_state,:)*motion_model_velocity(poses(prev_state,:),poses(state,:),u,alphasim);
        end
    end
    % Previsione con meauserement model
    for state = 1:size(poses,1)
        bel(state) = bel_pred(state,:)*measurement_model(poses(state,:),z,map);
    end
    bel = bel/sum(bel);

    % calcolo valore atteso
    est_pose = 0;
    for i = 1:size(poses,1)
        est_pose = est_pose + poses(i,:)*bel(i);
    end
    estimatedposes(t,:) = est_pose;
   
    figure(1);
    clf;
    hold on;
    %quiver(realposes(t, 1), realposes(t, 2),10*cos(realposes(t,3)),10*sin(realposes(t,3)),'MaxHeadSize', 2);
    %quiver(estimatedposes(t, 1), estimatedposes(t, 2),10*cos(estimatedposes(t,3)),10*sin(estimatedposes(t,3)),'MaxHeadSize', 2);
    scatter(poses(:,1),poses(:,2),20,bel,"filled");
    plot(map(:,1),map(:,2),'o','MarkerSize', 15, 'Color','g');
    plot(realposes(1:t, 1), realposes(1:t, 2), 'r-', 'LineWidth', 2);
    plot(estimatedposes(1:t, 1), estimatedposes(1:t, 2), 'b-', 'LineWidth', 2);
    axis equal;
    pause(0.01);
end

