%% RC phase-shift oscillator frequency analysis
% Supports Lab 5: RC phase-shift oscillator.
% The frequency equation assumes three equal RC sections.
% TODO: Replace illustrative R, C, and amplitude values with verified report
% values. Keep the measured frequency as NaN until it has been extracted.

clear;
clc;
close all;

resistanceOhm = 10e3;
capacitanceF = 10e-9;
measuredFrequencyHz = NaN; % TODO: Enter the verified measured frequency.
expectedPeakAmplitudeV = 2.0;

theoreticalFrequencyHz = 1 / ...
    (2 * pi * resistanceOhm * capacitanceF * sqrt(6));

if isnan(measuredFrequencyHz)
    percentageError = NaN;
else
    percentageError = abs((measuredFrequencyHz - theoreticalFrequencyHz) ...
        / theoreticalFrequencyHz) * 100;
end

fprintf('RC Phase-Shift Oscillator Analysis\n');
fprintf('----------------------------------\n');
fprintf('Resistance per section: %.3g ohm\n', resistanceOhm);
fprintf('Capacitance per section: %.3g F\n', capacitanceF);
fprintf('Theoretical frequency:   %.3f Hz\n', theoreticalFrequencyHz);

if isnan(measuredFrequencyHz)
    fprintf('Measured frequency:      TODO\n');
    fprintf('Percentage error:        TODO\n');
else
    fprintf('Measured frequency:      %.3f Hz\n', measuredFrequencyHz);
    fprintf('Percentage error:        %.2f %%\n', percentageError);
end

numberOfCycles = 5;
timeSeconds = linspace(0, numberOfCycles / theoreticalFrequencyHz, 1200);
expectedOutputV = expectedPeakAmplitudeV * ...
    sin(2 * pi * theoreticalFrequencyHz * timeSeconds);

figure('Color', 'w');
plot(timeSeconds * 1e3, expectedOutputV, 'b', 'LineWidth', 1.8);
grid on;

xlabel('Time (ms)');
ylabel('Expected output voltage (V)');
title(sprintf('Expected RC Oscillator Output at %.2f Hz', ...
    theoreticalFrequencyHz));
