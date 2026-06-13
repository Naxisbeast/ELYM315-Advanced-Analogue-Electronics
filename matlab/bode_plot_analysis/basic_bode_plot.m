%% First-order low-pass Bode magnitude plot
% Supports Assignment 2: Frequency response, noise, and feedback.
% TODO: Replace the illustrative gain and corner frequency if report values
% are selected for a published comparison.

clear;
clc;
close all;

dcGain = 10;             % V/V
cornerFrequencyHz = 1e3; % Hz
frequencyHz = logspace(1, 6, 1000);

% H(f) = A0 / (1 + j*f/fc)
magnitude = dcGain ./ sqrt(1 + (frequencyHz ./ cornerFrequencyHz).^2);
magnitudeDb = 20 * log10(magnitude);
cornerMagnitudeDb = 20 * log10(dcGain / sqrt(2));

figure('Color', 'w');
semilogx(frequencyHz, magnitudeDb, 'b', 'LineWidth', 1.8);
hold on;
xline(cornerFrequencyHz, '--r', 'Corner frequency', ...
    'LabelVerticalAlignment', 'bottom');
plot(cornerFrequencyHz, cornerMagnitudeDb, 'ro', ...
    'MarkerFaceColor', 'r');
grid on;

xlabel('Frequency (Hz)');
ylabel('Magnitude (dB)');
title('First-Order Low-Pass Frequency Response');
legend('Magnitude response', 'Corner frequency', '-3 dB point', ...
    'Location', 'southwest');

fprintf('DC gain: %.2f V/V (%.2f dB)\n', dcGain, 20 * log10(dcGain));
fprintf('Corner frequency: %.2f Hz\n', cornerFrequencyHz);
fprintf('Magnitude at corner: %.2f dB\n', cornerMagnitudeDb);
