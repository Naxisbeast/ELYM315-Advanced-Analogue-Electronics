%% Inverting amplifier analysis
% Supports Lab 1: Inverting amplifier.
% TODO: Replace illustrative component values with verified report values.

clear;
clc;

inputResistanceOhm = 10e3;
feedbackResistanceOhm = 47e3;
inputVoltageV = 0.50;
measuredOutputVoltageV = NaN; % TODO: Enter the verified measured value.

theoreticalGain = -feedbackResistanceOhm / inputResistanceOhm;
calculatedOutputVoltageV = theoreticalGain * inputVoltageV;

if isnan(measuredOutputVoltageV)
    percentageError = NaN;
elseif calculatedOutputVoltageV == 0
    percentageError = NaN;
    warning('Percentage error is undefined when the calculated output is zero.');
else
    percentageError = abs((measuredOutputVoltageV - calculatedOutputVoltageV) ...
        / calculatedOutputVoltageV) * 100;
end

comparison = table(calculatedOutputVoltageV, measuredOutputVoltageV, ...
    percentageError, 'VariableNames', ...
    {'CalculatedOutput_V', 'MeasuredOutput_V', 'PercentageError'});

fprintf('Inverting Amplifier Analysis\n');
fprintf('----------------------------\n');
fprintf('Input resistance:    %.3g ohm\n', inputResistanceOhm);
fprintf('Feedback resistance: %.3g ohm\n', feedbackResistanceOhm);
fprintf('Theoretical gain:     %.3f V/V\n', theoreticalGain);
fprintf('Input voltage:        %.3f V\n\n', inputVoltageV);
disp(comparison);

if isnan(measuredOutputVoltageV)
    fprintf('TODO: Enter measuredOutputVoltageV to calculate percentage error.\n');
end
