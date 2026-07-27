% === ПОДГОТОВКА ДАННЫХ С НОРМАЛИЗАЦИЕЙ ===
t = out.tout;
omega = out.omega;
if isstruct(out.I)
    I = out.I.signals.values;
else
    I = out.I;
end

% Параметры
km = 0.3303;
J_true = 0.0093;
dt = t(2) - t(1);

% Исходные данные
y = km * I;
phi_raw = gradient(omega, t);

% Сглаживание phi (движущееся среднее)
window_size = 11;  % нечётное число
phi = smoothdata(phi_raw, 'movmean', window_size);

% Нормализация: делим phi на его среднеквадратичное значение
phi_rms = sqrt(mean(phi.^2));
phi_norm = phi / phi_rms;
y_norm = y / phi_rms;  % y тоже нужно нормировать, чтобы уравнение сохранилось

% Теперь уравнение: y_norm = phi_norm * J_true
% (проверка)
disp('Проверка: y_norm ~ phi_norm * J_true');
figure;
plot(t, y_norm, 'b-', t, phi_norm * J_true, 'r--');
legend('y_{norm}', '\phi_{norm} * J_{true}');
title('Нормированные данные');
grid on;

disp(['Новый диапазон phi_norm: [' num2str(min(phi_norm)) ', ' num2str(max(phi_norm)) ']']);
disp(['Новый диапазон y_norm: [' num2str(min(y_norm)) ', ' num2str(max(y_norm)) ']']);