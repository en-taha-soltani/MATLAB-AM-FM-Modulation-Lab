clc
clear
close all

fs = 10000;
duration = 0.1;
t = 0:1/fs:duration-1/fs;

fm = 50;
fc = 1000;
A = 1;
mu = 0.7;
frequency_deviation = 100;

if fc <= fm || fc + frequency_deviation >= fs/2
    disp('Carrier and frequency deviation must satisfy the sampling frequency limit.')
    return
end

message = sin(2*pi*fm*t);
am_signal = am_modulator(message,A,fc,mu,t);
fm_signal = fm_modulator(message,A,fc,frequency_deviation,fs);

N = length(t);
frequency = fs*(0:floor(N/2))/N;

am_spectrum = single_sided_spectrum(am_signal);
fm_spectrum = single_sided_spectrum(fm_signal);

figure
plot(t,message,'LineWidth',1.5)
xlabel('Time (seconds)')
ylabel('Amplitude')
title('Message Signal')
grid on

figure
plot(t,am_signal,'LineWidth',1)
hold on
plot(t,A*(1+mu*message),'--','LineWidth',1)
plot(t,-A*(1+mu*message),'--','LineWidth',1)
xlabel('Time (seconds)')
ylabel('Amplitude')
title('AM Modulated Signal')
legend('AM signal','Upper envelope','Lower envelope')
grid on

figure
plot(t,fm_signal,'LineWidth',1)
xlabel('Time (seconds)')
ylabel('Amplitude')
title('FM Modulated Signal')
grid on

figure
plot(frequency,am_spectrum,'LineWidth',1.5)
xlim([0 2000])
xlabel('Frequency (Hz)')
ylabel('Magnitude')
title('AM Frequency Spectrum')
grid on

figure
plot(frequency,fm_spectrum,'LineWidth',1.5)
xlim([0 2000])
xlabel('Frequency (Hz)')
ylabel('Magnitude')
title('FM Frequency Spectrum')
grid on

disp('AM AND FM MODULATION LAB')
disp(['Message frequency: ',num2str(fm),' Hz'])
disp(['Carrier frequency: ',num2str(fc),' Hz'])
disp(['AM modulation index: ',num2str(mu)])
disp(['FM frequency deviation: ',num2str(frequency_deviation),' Hz'])
disp(['FM modulation index: ',num2str(frequency_deviation/fm)])

save('am_fm_results.mat','t','message','am_signal','fm_signal','frequency','am_spectrum','fm_spectrum')
