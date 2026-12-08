s.f = sin(2*pi*(0:0.01:2));
s.x = 0:0.01:2;
s.pavadinimas = 'f(x) = sin(2*pi*x)';
figure;
plot(s.x, s.f);
title(s.pavadinimas);
xlabel('x'); ylabel('f(x)');
grid on;

%%----------
while true
    a = input('a = ');
    b = input('b = ');
    c = input('c = ');
    x = input('x = ');
    f = a*x^2 + b*x + c;
    disp(['f(x) = ' num2str(f)]);
    if a == 0 && b == 0 && c == 1 && x == 1
        break;
    end
end

%%----------
p = [];
q = [];
while true
    p(end+1) = round(rand*5);
    q(end+1) = round(rand*7);
    if p(end) == q(end)
        break;
    end
end
figure;
plot(p, 'o-'); hold on;
plot(q, 's-');
legend('round(rand*5)', 'round(rand*7)');
xlabel('Iteracija'); ylabel('Skaicius');
grid on;
