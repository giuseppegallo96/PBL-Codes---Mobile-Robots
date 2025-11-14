function sample = sample_triangular_distribution(var)
% generate a single sample from a triangular distribution with variance var
    sample = var * (-1 + 2*rand(1)) * (-1 + 2*rand(1));
end