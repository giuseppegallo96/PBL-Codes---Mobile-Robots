function resampled_poses = resampling(weights,poses)
    SAMPLE_SIZE = size(poses,1);
    resampled_poses = zeros(SAMPLE_SIZE,3);

    % Calcolo CDF
    CDF = cumsum(weights);

    % Resampling
    for i = 1:SAMPLE_SIZE
        j = 1;
        rand_sample = rand();
        while CDF(j) <= rand_sample
            j = j+1;
        end
        resampled_poses(i,:) = poses(j,:);
    end
        
end