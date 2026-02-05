clc;
clear;
close all;

% Read image
I = imread('lord shiva.jpg');

% Convert to grayscale if RGB
if size(I,3) == 3
    I = rgb2gray(I);
end

I = im2double(I);

figure;
imshow(I);
title('Original Grayscale Image');

%% ===============================
% 1. IMAGE SHARPENING USING HIGH PASS FILTER
%% ===============================

% High Pass Filter mask
hpf = [-1 -1 -1;
       -1  8 -1;
       -1 -1 -1];

% Apply High Pass Filter
I_hpf = imfilter(I, hpf, 'replicate');

figure;
imshow(I_hpf, []);
title('High Pass Filtered Image');

% Sharpened Image (Original + HPF)
I_sharp = I + I_hpf;

figure;
imshow(I_sharp, []);
title('Sharpened Image using High Pass Filter');

%% ===============================
% 2. HOMOMORPHIC FILTERING
%% ===============================

% Log transform
I_log = log(1 + I);

% FFT
I_fft = fft2(I_log);
I_fft_shift = fftshift(I_fft);

% Create Homomorphic Filter
[M, N] = size(I);
D0 = 30;      % Cutoff frequency
rL = 0.5;     % Low frequency gain
rH = 2.0;     % High frequency gain
c = 1;        % Sharpness constant

[u, v] = meshgrid(1:N, 1:M);
D = sqrt((u - N/2).^2 + (v - M/2).^2);

H = (rH - rL) .* (1 - exp(-c * (D.^2 / D0^2))) + rL;

% Apply filter
I_homo = H .* I_fft_shift;

% Inverse FFT
I_ifft = real(ifft2(ifftshift(I_homo)));

% Exponential transform
I_homomorphic = exp(I_ifft) - 1;

figure;
imshow(I_homomorphic, []);
title('Homomorphic Filtered Image');
