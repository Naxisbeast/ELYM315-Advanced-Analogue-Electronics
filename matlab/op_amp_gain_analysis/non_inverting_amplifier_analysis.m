%% Non-inverting amplifier and voltage follower analysis
% Supports Lab 2: Non-inverting amplifier and voltage follower.
% TODO: Replace illustrative component values with verified report values.

clear;
clc;

feedbackResistanceOhm = 47e3;
groundResistanceOhm = 10e3;
inputVoltageV = 0.50;

measuredAmplifierOutputV = NaN; % TODO: Enter verified measured value.
measuredFollowerOutputV = NaN;  % TODO: Enter verified measured value.

nonInvertingGain = 1 + feedbackResistanceOhm / groundResistanceOhm;
calculatedAmplifierOutputV = nonInvertingGain * inputVoltageV;

voltageFollowerGain = 1;
calculatedFollowerOutputV = voltageFollowerGain * inputVoltageV;

if isnan(measuredAmplifierOutputV) || calculatedAmplifierOutputV == 0
    amplifierPercentageError = NaN;
else
    amplifierPercentageError = abs((measuredAmplifierOutputV - ...
        calculatedAmplifierOutputV) / calculatedAmplifierOutputV) * 100;
end

if isnan(measuredFollowerOutputV) || calculatedFollowerOutputV == 0
    followerPercentageError = NaN;
else
    followerPercentageError = abs((measuredFollowerOutputV - ...
        calculatedFollowerOutputV) / calculatedFollowerOutputV) * 100;
end

configuration = {'Non-inverting amplifier'; 'Voltage follower'};
calculatedGain = [nonInvertingGain; voltageFollowerGain];
calculatedOutputV = [calculatedAmplifierOutputV; calculatedFollowerOutputV];
measuredOutputV = [measuredAmplifierOutputV; measuredFollowerOutputV];
percentageError = [amplifierPercentageError; followerPercentageError];

comparison = table(configuration, calculatedGain, calculatedOutputV, ...
    measuredOutputV, percentageError, 'VariableNames', ...
    {'Configuration', 'CalculatedGain', 'CalculatedOutput_V', ...
    'MeasuredOutput_V', 'PercentageError'});

fprintf('Non-Inverting Amplifier and Voltage Follower Analysis\n');
fprintf('-----------------------------------------------------\n');
fprintf('Input voltage: %.3f V\n\n', inputVoltageV);
disp(comparison);

if any(isnan(measuredOutputV))
    fprintf('TODO: Enter the measured output values to calculate all errors.\n');
end
