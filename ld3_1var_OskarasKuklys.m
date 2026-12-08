t = linspace(-pi, pi, 50);
y = sin(t);
figure(1)
plot(t, y, 'r--')
axis([min(t) max(t) min(y) max(y)])
title('y(t) = sin(t)')
xlabel('t')
ylabel('y(t)')
legend('y = sin(t)', 'Location', 'northeastoutside')
grid on

x = linspace(-pi, pi, 50);
y1 = -x.^2 + 9;
y2 = x.^3 - 2*x.^2 - 9;
figure(2)
plot(x, y1, x, y2)
axis([min(x) max(x) min([y1 y2]) max([y1 y2])])
title('Funkcijos')
xlabel('x')
ylabel('y(x)')
legend('y = -x^2 + 9', 'y = x^3 - 2x^2 - 9', 'Location', 'northeastoutside')
grid on

%--------

P = [6 3 5 4; 1 6 2 6; 2 7 7 8; 4 6 2 1; 8 5 7 9; 3 2 6 8];
figure(3)
subplot(2, 1, 1)
bar(P')
ylim([0 10])
title('a)')
xlabel('l.d.')
ylabel('p')
legend('V. A.', 'A. G.', 'D. N.', 'A. T.', 'E. S.', 'J. S.', 'Location', 'northeastoutside')
subplot(2, 1, 2)
stem(mean(P))
xlim([0 5])
xticks(0:5)
ylim([0 10])
title('b)')
xlabel('l.d.')
ylabel('p')

%--------

t = 0:0.001:1;
A = 5;
f = 5;
sigma = 1.5;
U1 = 3;
U2 = 2;
signalas = A * sin(2*pi*f*t) + sigma * randn(size(t));
filtruotas = signalas;
filtruotas(abs(filtruotas) < U2) = 0;
virs = signalas > U1;

figure(4)
subplot(1, 2, 1)
plot(t, signalas, '-', 'LineWidth', 1.25)
hold on
plot(t, filtruotas, '--', 'LineWidth', 1.25)
yline(U1, 'r')
yline(U2, 'k')
hold off
axis([min(t) max(t) min(signalas) max(signalas)])
title('Pradinis ir filtruotas signalai', 'Color', 'b', 'FontSize', 14)
xlabel('t, s')
ylabel('U, V')
legend('Pradinis', 'Filtruotas', 'U1', 'U2')
grid on

subplot(1, 2, 2)
stem(t(virs), signalas(virs))
hold on
plot(t(signalas == max(signalas)), max(signalas), 'go')
plot(t(signalas == min(signalas)), min(signalas), 'bs')
hold off
axis([min(t) max(t) min(signalas) max(signalas)])
title('Reikšmės virš U1', 'Color', 'b', 'FontSize', 14)
xlabel('t, s')
ylabel('U, V')
legend('U > U1', 'Max', 'Min')
grid on
