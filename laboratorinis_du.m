a = 5:2:34;
b = exp(a);
c = a ./ b;
d = c';

A = [pi/2 3i; log(2) 2*pi];
B = [A; exp(A(1,1)) exp(A(1,2))];
C = sum(B, 2);

t = 0:0.001:1;
A = 5;
f = 5;
sigma = 1.5;
U1 = 3;
U2 = 2;

signalas = A * sin(2*pi*f*t);
triuksmas = sigma * randn(size(t));
signalas = signalas + triuksmas;

atrinktos = signalas(signalas > U1)
filtruotas = signalas;
filtruotas(abs(filtruotas) < U2) = 0;

nefiltruoto_dydis = length(signalas);
atrinktu_dydis = length(atrinktos);
max_min = [max(filtruotas) min(filtruotas)];


A = input('Įveskite vektorių A: ');
B = [A(10:end), A(1:9)];
disp('vektorius B yra:');
disp(B)