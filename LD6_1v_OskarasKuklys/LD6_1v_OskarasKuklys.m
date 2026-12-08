C = farenh2cels(100)
help farenh2cels

%%----------
global x y
x = 0:0.1:2*pi;
sincos
figure;
plot(x, y, ':rs');
whos global

%%----------
[s, c] = grafsincos(0:0.1:2*pi)
grafsincos(0:0.1:2*pi)
