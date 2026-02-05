clc;
clear;
close all;

% Read image
I = imread('lord shiva.jpg');

% Convert to grayscale if RGB
if size(I,3)==3
    I = rgb2gray(I);
end

figure;
imshow(I);
title('Original Image');


I_nn = imresize(I, 2, 'nearest');

figure;
imshow(I_nn);
title('Nearest Neighbor Interpolation');


I_bilinear = imresize(I, 2, 'bilinear');

figure;
imshow(I_bilinear);
title('Bilinear Interpolation');

I_bicubic = imresize(I, 2, 'bicubic');

figure;
imshow(I_bicubic);
title('Bicubic Interpolation');


I_rot = imrotate(I, 45, 'bilinear', 'crop');

figure;
imshow(I_rot);
title('Image Rotated by 45 Degrees');

% Crop format: [x y width height]
I_crop = imcrop(I, [100 100 300 300]);

figure;
imshow(I_crop);
title('Cropped Image');


I_sp = imnoise(I, 'salt & pepper', 0.05);

figure;
imshow(I_sp);
title('Image with Salt & Pepper Noise');


I_gauss = imnoise(I, 'gaussian', 0, 0.01);

figure;
imshow(I_gauss);
title('Image with Gaussian Noise');

h = fspecial('average', [3 3]);
I_mean = imfilter(I_gauss, h);

figure;
imshow(I_mean);
title('Mean Filtered Image (Linear Filtering)');

I_median = medfilt2(I_sp, [3 3]);

figure;
imshow(I_median);
title('Median Filtered Image (Adaptive Filtering)');

figure;
imhist(I);
title('Histogram of Original Image');

figure;
imhist(I_sp);
title('Histogram of Noisy Image');

I_histeq = histeq(I);

figure;
imshow(I_histeq);
title('Histogram Equalized Image');

figure;
imhist(I_histeq);
title('Histogram after Equalization');

%% ================= FILTERING OPERATIONS =================

% Convert to grayscale if needed
if size(I,3) == 3
    I = rgb2gray(I);
end

figure;
imshow(I);
title('Original Grayscale Image');

%% 1. Image Averaging Filter
avg_filter = fspecial('average', [3 3]);
I_avg = imfilter(I, avg_filter, 'replicate');

figure;
imshow(I_avg);
title('Image Averaging Filter');

%% 2. Mean Filter
mean_filter = ones(3,3) / 9;
I_mean = imfilter(I, mean_filter, 'replicate');

figure;
imshow(I_mean);
title('Mean Filtered Image');

%% 3. Ordered Statistics Filters

% (a) Median Filter
I_median = medfilt2(I, [3 3]);

figure;
imshow(I_median);
title('Median Filter (Ordered Statistics)');

% (b) Maximum Filter
I_max = ordfilt2(I, 9, ones(3,3));

figure;
imshow(I_max);
title('Maximum Filter');

% (c) Minimum Filter
I_min = ordfilt2(I, 1, ones(3,3));

figure;
imshow(I_min);
title('Minimum Filter');

%% Comparison
figure;
subplot(2,3,1), imshow(I), title('Original');
subplot(2,3,2), imshow(I_avg), title('Averaging');
subplot(2,3,3), imshow(I_mean), title('Mean');
subplot(2,3,4), imshow(I_median), title('Median');
subplot(2,3,5), imshow(I_max), title('Maximum');
subplot(2,3,6), imshow(I_min), title('Minimum');


 












