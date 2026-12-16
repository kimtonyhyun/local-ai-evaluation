function run_pca(movie_source, varargin)
% Run PCA on a movie and save the result to pca_n<N>.mat.
% Supply the requested number of PCs as 'num_PCs', N.
% Add 'medfilt' for per-frame median filtering with halfwidth 1,
% or 'medfilt', X to specify a positive integer halfwidth.
%
% Example usage:
%   run_pca('c9m7d25_dff.hdf5', 'num_PCs', 500, 'medfilt', 2);

num_PCs = [];
do_medfilt = 0;
medfilt_halfwidth = 1;

k = 1;
while k <= numel(varargin)
    switch lower(varargin{k})
        case 'num_pcs'
            if k == numel(varargin)
                error('Missing value for num_PCs.');
            end
            k = k + 1;
            validateattributes(varargin{k}, {'numeric'}, ...
                {'scalar','real','finite','integer','positive'}, mfilename, 'num_PCs');
            num_PCs = double(varargin{k});
        case 'medfilt'
            do_medfilt = 1;
            if k < numel(varargin) && isnumeric(varargin{k+1})
                k = k + 1;
                validateattributes(varargin{k}, {'numeric'}, ...
                    {'scalar','real','finite','integer','positive'}, mfilename, 'medfilt_halfwidth');
                medfilt_halfwidth = double(varargin{k});
            end
        otherwise
            error('Unknown run_pca option.');
    end
    k = k + 1;
end
if isempty(num_PCs)
    error('Specify the number of PCs using ''num_PCs'', N.');
end

fprintf('%s: Loading %s...\n', datestr(now), movie_source);
M = load_movie(movie_source);
[height, width, num_frames] = size(M);

% Median filter the movie (optional)
if do_medfilt
    medfilt_neighborhood = (1+2*medfilt_halfwidth)*[1 1];

    for idx_frame = 1:num_frames
        frame = M(:,:,idx_frame);
        M(:,:,idx_frame) = medfilt2(frame, medfilt_neighborhood);
        if mod(idx_frame,1000)== 0
            fprintf('%s: Median-filtered %d frames (out of %d)...\n',...
                datestr(now),idx_frame, num_frames);
        end
    end

    fprintf('%s: Finished median filtering!\n', datestr(now));
end

% Reshape movie into [space x time] matrix
num_pixels = height * width;
M = reshape(M, num_pixels, num_frames);

% Make each frame zero-mean in place
mean_M = mean(M,1);
M = bsxfun(@minus, M, mean_M);

% PCA
%------------------------------------------------------------
[filters, traces, S] = compute_pca(M, num_PCs); %#ok<*NASGU,*ASGLU>
S = diag(S); % Save only the diagonal of S

savename = sprintf('pca_n%d.mat', num_PCs);

info.movie_height = height;
info.movie_width  = width;
info.movie_frames = num_frames;
info.num_PCs = num_PCs; 

info.medfilt.enabled = do_medfilt;  %#ok<*STRNU>
info.medfilt.halfwidth = medfilt_halfwidth;

save(savename, 'info', 'filters', 'traces', 'S');

fprintf('%s: All done!\n', datestr(now));