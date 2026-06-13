# MATLAB Analysis

These scripts support the portfolio with reproducible calculations and plots. The default component values are illustrative and should be replaced with values from the original assignment or laboratory work before publishing final results.

| Analysis | Script | Output |
|---|---|---|
| Feedback and bandwidth | [`feedback_bandwidth_analysis.m`](feedback_bandwidth_tradeoff/feedback_bandwidth_analysis.m) | Gain-bandwidth product, feedback factor, closed-loop gain, and resistance changes |
| First-order Bode response | [`basic_bode_plot.m`](bode_plot_analysis/basic_bode_plot.m) | Magnitude response with the corner frequency marked |
| Inverting amplifier | [`inverting_amplifier_analysis.m`](op_amp_gain_analysis/inverting_amplifier_analysis.m) | Theoretical output and measured-value comparison |
| Non-inverting amplifier | [`non_inverting_amplifier_analysis.m`](op_amp_gain_analysis/non_inverting_amplifier_analysis.m) | Amplifier and voltage-follower comparison |
| Inverting adder | [`inverting_adder_waveform.m`](adder_circuits/inverting_adder_waveform.m) | Input and inverted summed-output waveforms |
| Non-inverting adder | [`non_inverting_adder_waveform.m`](adder_circuits/non_inverting_adder_waveform.m) | Simplified resistor-network input and amplified output |
| RC oscillator | [`rc_oscillator_frequency_analysis.m`](rc_phase_shift_oscillator/rc_oscillator_frequency_analysis.m) | Theoretical frequency, error calculation, and expected waveform |

## Running the Scripts

1. Open MATLAB and set the current folder to the directory containing the selected script.
2. Review the editable values at the top of the script.
3. Replace `NaN` measured-value placeholders only when verified measurements are available.
4. Run the script and inspect the Command Window output or generated figure.
5. Export selected plots with descriptive filenames for use as portfolio evidence.

<!-- TODO: Replace illustrative component values with the exact values from the submitted work. -->
<!-- TODO: Export clean plot images after verifying titles, units, and measurement values. -->

