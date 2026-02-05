clc;
clear;
close all;

% Read image
I = imread('lord shiva.jpg');

% Convert to grayscale if RGB
if size(I,3) == 3
    I = rgb2gray(I);
end

figure;
imshow(I);
title('Original Image (Given Image)');

%% ===============================
% 1. NOISE REMOVAL USING LINEAR FILTER
% Mean Filter – removes Gaussian type noise
%% ===============================

mean_filter = fspecial('average', [3 3]);
I_mean = imfilter(I, mean_filter, 'replicate');

figure;
imshow(I_mean);
title('Noise Removed using Mean Filter');

%% ===============================
% 2. NOISE REMOVAL USING ADAPTIVE FILTER
% Median Filter – removes Salt & Pepper noise
%% ===============================

I_median = medfilt2(I, [3 3]);

figure;
imshow(I_median);
title('Noise Removed using Median Filter');

%% ===============================
% 3. COMPARISON
%% ===============================

figure;
subplot(1,3,1), imshow(I), title('Original');
subplot(1,3,2), imshow(I_mean), title('Mean Filter');
subplot(1,3,3), imshow(I_median), title('Median Filter');
