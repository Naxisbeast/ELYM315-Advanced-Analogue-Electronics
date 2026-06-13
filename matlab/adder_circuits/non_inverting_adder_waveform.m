%% Simplified non-inverting adder waveform simulation
% Supports Lab 4: Non-inverting adder.
% This example uses equal input resistors, so the non-inverting node is the
% average of the two ideal source voltages. Actual results depend on the
% complete resistor network and source impedances used in the circuit.
% TODO: Replace illustrative network values with verified report values.

clear;
clc;
close all;

sampleRateHz = 100e3;
durationSeconds = 5e-3;
timeSeconds = 0:1/sampleRateHz:durationSeconds;

inputResistance1Ohm = 10e3;
inputResistance2Ohm = 10e3;
feedbackResistanceOhm = 30e3;
groundResistanceOhm = 10e3;

input1V = 0.40 * sin(2 * pi * 1e3 * timeSeconds);
input2V = 0.20 * sin(2 * pi * 2e3 * timeSeconds);

conductance1 = 1 / inputResistance1Ohm;
conductance2 = 1 / inputResistance2Ohm;
nonInvertingNodeV = (input1V * conductance1 + input2V * conductance2) ...
    / (conductance1 + conductance2);

closedLoopGain = 1 + feedbackResistanceOhm / groundResistanceOhm;
outputV = closedLoopGain * nonInvertingNodeV;

figure('Color', 'w');
plot(timeSeconds * 1e3, input1V, 'LineWidth', 1.2);
hold on;
plot(timeSeconds * 1e3, input2V, 'LineWidth', 1.2);
plot(timeSeconds * 1e3, outputV, 'k', 'LineWidth', 1.8);
grid on;

xlabel('Time (ms)');
ylabel('Voltage (V)');
title('Simplified Non-Inverting Adder Response');
legend('V_1', 'V_2', 'V_{out}', 'Location', 'best');

fprintf('Non-inverting closed-loop gain: %.3f V/V\n', closedLoopGain);
fprintf(['Model note: update the resistor network to match the practical ' ...
    'circuit before comparing results.\n']);
