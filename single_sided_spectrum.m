function spectrum = single_sided_spectrum(signal)

N = length(signal);
transform = fft(signal);
two_sided = abs(transform/N);
spectrum = two_sided(1:floor(N/2)+1);

if rem(N,2) == 0
    spectrum(2:end-1) = 2*spectrum(2:end-1);
else
    spectrum(2:end) = 2*spectrum(2:end);
end

end
