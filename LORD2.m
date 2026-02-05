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




