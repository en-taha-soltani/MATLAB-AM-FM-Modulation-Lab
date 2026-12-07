function y = am_modulator(message,A,fc,mu,t)

carrier = cos(2*pi*fc*t);
y = A*(1+mu*message).*carrier;

end
