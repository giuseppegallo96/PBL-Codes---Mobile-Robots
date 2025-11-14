% Inizializzazione delle variabili
X_MAX = 10;
X_MIN = 0;
Y_MAX = 10;
Y_MIN = 0;
THETA_MAX = 2*pi;
THETA_MIN = 0;
X_LIMITS = [X_MIN,X_MAX];
Y_LIMITS = [Y_MIN,Y_MAX];
THETA_LIMITS = [THETA_MIN,THETA_MAX];
SAMPLE_NUMBER = 3000;
TIME_LIMIT = 200;
% Inizializzazione dei pesi
w = ones(SAMPLE_NUMBER,1);

% Inizializzazione dei beacon
beacon_1 = [2;8];
beacon_2 = [8;8];
beacon_3 = [5;2];
map = [beacon_1,beacon_2,beacon_3];

% Generazione del set di particelle iniziale
poses = generate_initial_distribution(X_MAX,X_MIN,Y_MAX,Y_MIN,THETA_MAX,THETA_MIN,SAMPLE_NUMBER);

% Posa iniziale reale casuale
pose = [X_MIN+(X_MAX-X_MIN)*rand(),Y_MIN+(Y_MAX-Y_MIN)*rand(),THETA_MIN+(THETA_MAX-THETA_MIN)*rand()];

% Calcolo della prima scansione dalla posa iniziale
z_t = noisy_z_generator(pose,map,0.5);

figure;
axis([X_LIMITS Y_LIMITS]);
axis equal;
hold on
plot(beacon_1(1),beacon_1(2),Marker="o")
plot(beacon_2(1),beacon_2(2),Marker="o")
plot(beacon_3(1),beacon_3(2),Marker="o")
plot(pose(1),pose(2),"xg");

% Matrice che tiene traccia delle pose reali nel tempo
real_poses = zeros(TIME_LIMIT,3);
% Matrice che tiene traccia della media delle particelle nel tempo
particles_means = zeros(TIME_LIMIT,3);
% Matrice che tiene traccia della particella a peso maggiore
max_weight_poses = zeros(TIME_LIMIT,3);

for t = 1:1:TIME_LIMIT

    u_t = [0.004*sqrt(t),0.01];
    pose = sample_velocity_model(pose,[0.001 0.001 0.0005 0.0005 0.0001 0.0001],u_t);
    real_poses(t,:) = pose;
    z_t = noisy_z_generator(pose,map,0.5);

    % Ciclo per il calcolo dei pesi
    for j = 1:SAMPLE_NUMBER
        poses(j,:) = sample_velocity_model(poses(j,:),100*[0.001 0.001 0.0005 0.0005 0.0001 0.0001],u_t);
        particle_pose = poses(j,:);
        w(j) = measurement_model(particle_pose(1,1:2)',z_t,map);
    end

    w = w/sum(w);
    
    plot(poses(:,1),poses(:,2),".r");

    particle_mean = sum(poses)/SAMPLE_NUMBER;
    particles_means(t,:) = particle_mean;

    poses = resampling(w,poses);
    
    % Prendo la particella con peso massimo
    [w_max,index] = max(w);
    max_weight_pose = poses(index,:);
    max_weight_poses(t,:) = max_weight_pose;

    hold on
    axis([X_LIMITS Y_LIMITS]);
    axis equal;
    plot(particle_mean(1),particle_mean(2),"ob")
    plot(beacon_1(1),beacon_1(2),Marker="o")
    plot(beacon_2(1),beacon_2(2),Marker="o")
    plot(beacon_3(1),beacon_3(2),Marker="o")
    plot(pose(1),pose(2),"xg");
    plot(max_weight_pose(1),max_weight_pose(2),"xy")
    % quiver meglio rappresentarla fuori dal for per efficienza computazionale
    % quiver(poses(:,1),poses(:,2),cos(poses(:,3)),sin(poses(:,3)),0.1)
    pause(0.001);
    clf;
end

errors = real_poses - particles_means;
errors(:,3) = mod(errors(:,3) + pi, 2*pi) - pi;
figure;
title("Mean error")
hold on
plot(1:TIME_LIMIT,errors(:,1));
plot(1:TIME_LIMIT,errors(:,2));
plot(1:TIME_LIMIT,errors(:,3));
legend("X error","Y error","Theta error")


weight_error = real_poses - max_weight_poses;
weight_error(:,3) = mod(weight_error(:,3) + pi, 2*pi) - pi;
figure;
title("Max weight error")
hold on
plot(1:TIME_LIMIT,weight_error(:,1));
plot(1:TIME_LIMIT,weight_error(:,2));
plot(1:TIME_LIMIT,weight_error(:,3));
legend("X error","Y error","Theta error")





