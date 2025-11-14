% parametri sensori
sigma_z_real = 0.1;
alpha_real = [0.001*ones(2,1), 0.0005*ones(2,1), 0.0001*ones(2,1)];
sigma_z_sim = 2;
alpha_sim = 10*alpha_real;

% covarianza rumore w sullo stato
Q = 20*eye(2);

% covarianza rumore v sull'uscita
R = 50*eye(3);

% valore atteso e covarianza stato iniziale
x0_mean = [20 30 0];
P0 = 4 * eye(3);

% stato iniziale reale
real_pose = x0_mean;

% input control
u = @(t)[0.04*sqrt(t) + 0.4, 0.01];
