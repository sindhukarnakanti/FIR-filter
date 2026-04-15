clc;
clear;
close all;

% Input signal
x = [1 2 3 4 5 6 7 8];

% FIR filter coefficients (Low-pass type)
h = [1 2 2 1];

% Apply FIR filter
y = filter(h, 1, x);

% Display output
disp('Filtered Output:');
disp(y);

% Plot input vs output
figure;
subplot(2,1,1);
stem(x, 'filled');
title('Input Signal');
xlabel('n'); ylabel('Amplitude');

subplot(2,1,2);
stem(y, 'filled');
title('FIR Filter Output');
xlabel('n'); ylabel('Amplitude');