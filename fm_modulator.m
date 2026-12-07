function y = fm_modulator(message,A,fc,frequency_deviation,fs)

dt = 1/fs;
phase = 2*pi*fc*(0:length(message)-1)*dt + 2*pi*frequency_deviation*cumsum(message)*dt;
y = A*cos(phase);

end
