% Параметры двигателя
km = 0.3303;
B = 0;  % трением пренебрегаем
J_true = 0.009295;

% Вычисляем y = km * I
y = km * I;

% Вычисляем производную скорости φ = dω/dt
phi = gradient(omega, t);

% Визуализация регрессионных данных
figure('Name', 'Регрессионные данные');
subplot(2,1,1);
plot(t, y, 'b-', 'LineWidth', 1.5);
xlabel('Время, с');
ylabel('y, Н·м');
title('Выходной сигнал y(t) = k_m \cdot i(t)');
grid on;

subplot(2,1,2);
plot(t, phi, 'r-', 'LineWidth', 1.5);
xlabel('Время, с');
ylabel('\phi, рад/с^2');
title('Регрессор \phi(t) = d\omega/dt');
grid on;

% Проверка: должно быть y ≈ φ * J_true
y_calc = phi * J_true;
figure('Name', 'Проверка регрессии');
plot(t, y, 'b-', t, y_calc, 'r--', 'LineWidth', 1.5);
xlabel('Время, с');
ylabel('Значение');
legend('y = k_m·i', 'φ·J_{true}');
title('Проверка корректности регрессионной модели');
grid on;