%% Feedback and bandwidth trade-off analysis
% Supports Assignment 1: Feedback and voltage regulator analysis.
% TODO: Replace the illustrative design values with verified report values.

clear;
clc;

openLoopGain = 200000;                 % V/V
originalBandwidthHz = 5;               % Hz
requiredClosedLoopBandwidthHz = 100e3; % Hz
openLoopInputResistanceOhm = 2e6;      % ohm
openLoopOutputResistanceOhm = 75;      % ohm

gainBandwidthProductHz = openLoopGain * originalBandwidthHz;
closedLoopGain = gainBandwidthProductHz / requiredClosedLoopBandwidthHz;

% Af = A / (1 + A*beta), rearranged to solve for beta.
feedbackFactor = (openLoopGain / closedLoopGain - 1) / openLoopGain;
desensitivityFactor = 1 + openLoopGain * feedbackFactor;

inputResistanceWithFeedbackOhm = ...
    openLoopInputResistanceOhm * desensitivityFactor;
outputResistanceWithFeedbackOhm = ...
    openLoopOutputResistanceOhm / desensitivityFactor;

fprintf('Feedback and Bandwidth Analysis\n');
fprintf('-------------------------------\n');
fprintf('Open-loop gain:                  %.3g V/V\n', openLoopGain);
fprintf('Original bandwidth:              %.3g Hz\n', originalBandwidthHz);
fprintf('Gain-bandwidth product:           %.3g Hz\n', gainBandwidthProductHz);
fprintf('Required closed-loop bandwidth:   %.3g Hz\n', requiredClosedLoopBandwidthHz);
fprintf('Required closed-loop gain:        %.3f V/V\n', closedLoopGain);
fprintf('Feedback factor (beta):           %.6g\n', feedbackFactor);
fprintf('Desensitivity factor (1 + A*beta): %.3f\n', desensitivityFactor);
fprintf('Input resistance with feedback:   %.3g ohm\n', ...
    inputResistanceWithFeedbackOhm);
fprintf('Output resistance with feedback:  %.3g ohm\n', ...
    outputResistanceWithFeedbackOhm);
