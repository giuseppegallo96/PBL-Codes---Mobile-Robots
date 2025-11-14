pose = [0,0];
for i=1:1:50
    pose = sample_velocity_model(pose,[0.001 0.001 0.001 1 1 1],i);
    plot(pose(1),pose(2),"Marker","o")
    hold on
end