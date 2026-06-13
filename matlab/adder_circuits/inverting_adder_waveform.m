%% Inverting adder waveform simulation
% Supports Lab 3: Inverting adder.
% TODO: Replace illustrative resistances and signals with verified report
% values before publishing a measured-versus-simulated comparison.

clear;
clc;
close all;

sampleRateHz = 100e3;
durationSeconds = 5e-3;
timeSeconds = 0:1/sampleRateHz:durationSeconds;

inputResistance1Ohm = 10e3;
inputResistance2Ohm = 20e3;
feedbackResistanceOhm = 10e3;

input1V = 0.50 * sin(2 * pi * 1e3 * timeSeconds);
input2V = 0.25 * sin(2 * pi * 2e3 * timeSeconds);

outputV = -feedbackResistanceOhm .* ...
    (input1V ./ inputResistance1Ohm + input2V ./ inputResistance2Ohm);

figure('Color', 'w');
plot(timeSeconds * 1e3, input1V, 'LineWidth', 1.2);
hold on;
plot(timeSeconds * 1e3, input2V, 'LineWidth', 1.2);
plot(timeSeconds * 1e3, outputV, 'k', 'LineWidth', 1.8);
grid on;

xlabel('Time (ms)');
ylabel('Voltage (V)');
title('Inverting Adder: Inputs and Inverted Summed Output');
legend('V_1', 'V_2', 'V_{out}', 'Location', 'best');

fprintf('Input 1 weighting: %.3f\n', ...
    -feedbackResistanceOhm / inputResistance1Ohm);
fprintf('Input 2 weighting: %.3f\n', ...
    -feedbackResistanceOhm / inputResistance2Ohm);
