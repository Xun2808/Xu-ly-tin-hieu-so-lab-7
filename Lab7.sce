
// ==================== BAI TAP 6 ====================

function y = circconv_fft(x, h)
    x = matrix(x, 1, -1);
    h = matrix(h, 1, -1);

    if length(x) <> length(h) then
        error("Hai day phai co cung do dai.");
    end

    y = ifft(fft(x) .* fft(h));
endfunction


function y = circconv_direct(x, h)
    x = matrix(x, 1, -1);
    h = matrix(h, 1, -1);

    if length(x) <> length(h) then
        error("Hai day phai co cung do dai.");
    end

    N = length(x);
    y = zeros(1, N);

    for n = 1:N
        for m = 1:N
            idx = modulo(n - m, N) + 1;
            y(n) = y(n) + x(m) * h(idx);
        end
    end
endfunction


x6 = [1 2 3 4];
h6 = [2 1 0 -1];

y6_fft = circconv_fft(x6, h6);
y6_direct = circconv_direct(x6, h6);

disp("EXERCISE 6 - Circular convolution using FFT:");
disp(y6_fft);

disp("EXERCISE 6 - Circular convolution directly:");
disp(y6_direct);

disp("EXERCISE 6 - Maximum absolute error:");
disp(max(abs(y6_fft - y6_direct)));


// ==================== BAI TAP 7 ====================

function y = linconv_fft(x, h)
    x = matrix(x, 1, -1);
    h = matrix(h, 1, -1);

    L = length(x) + length(h) - 1;

    X = fft([x zeros(1, L - length(x))]);
    H = fft([h zeros(1, L - length(h))]);

    y = ifft(X .* H);

    if isreal(x) & isreal(h) then
        y = real(y);
    end
endfunction


x7 = [1 2 3];
h7 = [4 5];

y7_fft = linconv_fft(x7, h7);
y7_conv = conv(x7, h7);

disp("EXERCISE 7 - Linear convolution using FFT:");
disp(y7_fft);

disp("EXERCISE 7 - Linear convolution using conv:");
disp(y7_conv);

disp("EXERCISE 7 - Maximum absolute error:");
disp(max(abs(y7_fft - y7_conv)));


// ==================== BAI TAP 8 ====================

x8 = rand(1, 126);
g8 = rand(1, 126);


// METHOD 1

y8_method1 = conv(x8, g8);


// METHOD 2

X8_method2 = fft([x8 zeros(1, 120)]);
G8_method2 = fft([g8 zeros(1, 120)]);

Y8_method2 = X8_method2 .* G8_method2;

y8_method2 = ifft(Y8_method2);


// METHOD 3

X8_method3 = fft([x8 zeros(1, 125)]);
G8_method3 = fft([g8 zeros(1, 125)]);

Y8_method3 = X8_method3 .* G8_method3;

y8_method3 = ifft(Y8_method3);


// METHOD 4

X8_method4 = fft([x8 zeros(1, 130)]);
G8_method4 = fft([g8 zeros(1, 130)]);

Y8_method4 = X8_method4 .* G8_method4;

y8_method4 = ifft(Y8_method4);


disp("EXERCISE 8 - Method 1:");
disp(y8_method1);

disp("EXERCISE 8 - Method 2:");
disp(y8_method2);

disp("EXERCISE 8 - Method 3:");
disp(y8_method3);

disp("EXERCISE 8 - Method 4:");
disp(y8_method4);


disp("EXERCISE 8 - Length of each result:");
disp([length(y8_method1), length(y8_method2), length(y8_method3), length(y8_method4)]);


disp("EXERCISE 8 - Method 3 maximum absolute error:");
disp(max(abs(real(y8_method3) - y8_method1)));

disp("EXERCISE 8 - Method 4 maximum absolute error:");
disp(max(abs(real(y8_method4(1:251)) - y8_method1)));
