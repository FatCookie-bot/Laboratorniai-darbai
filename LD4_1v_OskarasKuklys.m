%%----------
[theta, r] = meshgrid(linspace(0, 2*pi, 50), linspace(0, 1, 30));
x = r.*cos(theta);
y = r.*sin(theta);
z = 1 - 2*x.^2 - 3*y.^2;
figure;
surf(x, y, z);
colormap(jet);
shading interp;
view(45, 30);
xlabel('x'); ylabel('y'); zlabel('f(x,y)');
title('f(x,y) = 1 - 2x^2 - 3y^2');
grid on;

%%----------
[x, y] = meshgrid(linspace(-2, 2, 50));
z = sin(abs(x+y)/20) .* exp(-abs(x+y));
figure;
surf(x, y, z);
colormap(hot);
shading interp;
view(60, 30);
xlabel('x'); ylabel('y'); zlabel('f(x,y)');
title('f(x,y) = sin(|x+y|/20) * e^{-|x+y|}');
grid on;

%%----------
[x, y] = meshgrid(linspace(-1, 1, 30));
z = 1 - (x.^2 + y.^2);
figure;
subplot(1, 3, 1);
surf(x, y, z);
shading flat;
title('shading flat');

subplot(1, 3, 2);
surf(x, y, z);
shading faceted;
title('shading faceted');

subplot(1, 3, 3);
surf(x, y, z);
shading interp;
title('shading interp');