% Загрузка (как работало раньше)
t = out.tout;
omega = out.omega;
if isstruct(out.I)
    I = out.I.signals.values;
else
    I = out.I;
end

% Параметры
km = 0.3303;
J_model = 0.0023;  % истинное значение J в модели
dt = t(2) - t(1);

% Регрессия
y = km * I;
phi = gradient(omega, t);

% Проверка
figure;
plot(t, y, 'b-', t, phi * J_model, 'r--');
xlabel('Время, с');
ylabel('Момент, Н·м');
legend('y = k_m*i', '\phi * J_{model}');
title('Проверка регрессии');
grid on;