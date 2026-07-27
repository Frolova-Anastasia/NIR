% Подбор оптимального J методом наименьших квадратов
% Решаем уравнение: y = φ * J
J_opt = (phi' * phi) \ (phi' * y);

disp('Исходное J из лабораторных: 0.009295');
disp(['Оптимальное J для модели: ' num2str(J_opt)]);

% Визуализация
figure;
plot(t, y, 'b-', 'LineWidth', 1.5); hold on;
plot(t, phi * 0.009295, 'r--', 'LineWidth', 1.2);
plot(t, phi * J_opt, 'g--', 'LineWidth', 1.2);
xlabel('Время, с');
ylabel('Момент, Н·м');
legend('y = k_m·i', 'φ·J_{лаб}', 'φ·J_{МНК}');
title('Подбор момента инерции J');
grid on;