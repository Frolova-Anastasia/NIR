% Диагностика регрессии
figure;
subplot(2,1,1);
plot(t, y, 'b-', 'LineWidth', 1);
xlabel('Время, с');
ylabel('y = k_m * i, Н·м');
title('Выходной сигнал y(t)');
grid on;

subplot(2,1,2);
plot(t, phi, 'r-', 'LineWidth', 1);
xlabel('Время, с');
ylabel('phi = d\omega/dt, рад/с^2');
title('Регрессор \phi(t)');
grid on;

% Проверка: должны быть похожи по форме
figure;
plot(t, y, 'b-', t, phi * 0.001, 'r--');
xlabel('Время, с');
ylabel('Значение');
legend('y', 'phi * 0.001');
title('Сравнение формы сигналов');
grid on;