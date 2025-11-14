function F_x = Fx(pose,u)    

dt = 1;

v = u(1);
w = u(2);

if w == 0
    w = eps;
end

r = v/w;

x = pose(1);
y = pose(2);
theta = pose(3);

F_x = [1, 0, (v*(cos(theta + dt*w) - cos(theta)))/w; 
      0, 1, (v*(sin(theta + dt*w) - sin(theta)))/w;
      0, 0, 1];
end

