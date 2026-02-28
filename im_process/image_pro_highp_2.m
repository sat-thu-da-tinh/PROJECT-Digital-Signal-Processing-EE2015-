
%doc hinh anh
A = imread('test_5.png');
%chuyen thanh trang den
A = rgb2gray(A);
%lay kich thuoc hinh anh
[m,n] = size(A);


% tan so cat va bac bo loc
fc = 10;
N = 2;

% Determination of image center
p = round(m/2);
q = round(n/2);

%the filter Mask
H = zeros(m,n);
for i = 1:m
    for j = 1:n
        d = (i-p).^2+(j-q).^2;
        if d~=0
            H(i,j) = (1/(1+(fc*fc/d).^(2*N)));
        end
    end
end
% Input image  in frequency domain
A_f = fftshift(fft2(A));

% Apply the Butterworth filter
B = A_f.*H;
C = abs(ifft2(B));

% Displaying the input and output images
subplot(2,2,1), imshow(A),title('hinh ban dau');

subplot(2,2,4), imshow(uint8(C)),title('hinh da qua bo loc');