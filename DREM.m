% DREM метод (нормализованный)
alpha1 = 5;
alpha2 = 10;
gamma_drem = 0.5;

% Ручная фильтрация нормированных данных
y_f1 = zeros(length(t), 1);
phi_f1 = zeros(length(t), 1);
y_f2 = zeros(length(t), 1);
phi_f2 = zeros(length(t), 1);

for k = 2:length(t)
    dt_k = t(k) - t(k-1);
    if dt_k > 0
        y_f1(k) = y_f1(k-1) + alpha1 * dt_k * (y_norm(k) - y_f1(k-1));
        phi_f1(k) = phi_f1(k-1) + alpha1 * dt_k * (phi_norm(k) - phi_f1(k-1));
        y_f2(k) = y_f2(k-1) + alpha2 * dt_k * (y_norm(k) - y_f2(k-1));
        phi_f2(k) = phi_f2(k-1) + alpha2 * dt_k * (phi_norm(k) - phi_f2(k-1));
    end
end

% Смешивание
window = 30;
Delta = zeros(length(t), 1);
Z = zeros(length(t), 1);

for k = window:length(t)
    idx = (k-window+1):k;
    phi1_mean = mean(phi_f1(idx));
    phi2_mean = mean(phi_f2(idx));
    y1_mean = mean(y_f1(idx));
    y2_mean = mean(y_f2(idx));
    
    Delta(k) = phi1_mean^2 + phi2_mean^2;
    if abs(Delta(k)) > 1e-4
        Z(k) = phi1_mean * y1_mean + phi2_mean * y2_mean;
    end
end

J_hat_drem = zeros(length(t), 1);
J_hat_drem(1) = 0.001;

for k = 2:length(t)
    if abs(Delta(k)) > 1e-4
        error_drem = Z(k) - Delta(k) * J_hat_drem(k-1);
        J_hat_drem(k) = J_hat_drem(k-1) + gamma_drem * Delta(k) * error_drem * dt;
    else
        J_hat_drem(k) = J_hat_drem(k-1);
    end
    
    if J_hat_drem(k) < 0
        J_hat_drem(k) = 0.0001;
    end
end

final_error = abs(J_hat_drem(end) - J_true) / J_true * 100;
disp(['Конечная ошибка DREM: ' num2str(final_error) '%']);

idx_5pct = find(abs(J_hat_drem - J_true) <= 0.05 * J_true, 1, 'first');
if ~isempty(idx_5pct)
    t_conv_drem = t(idx_5pct);
    disp(['Сходимость за ' num2str(t_conv_drem) ' с']);
else
    t_conv_drem = NaN;
    disp(['Последнее Ĵ = ' num2str(J_hat_drem(end))]);
end

figure('Name', 'DREM метод (нормализованный)');
plot(t, J_hat_drem, 'r-', 'LineWidth', 1.5); hold on;
yline(J_true, 'r--', 'LineWidth', 1.5);
yline(J_true * 1.05, 'k:', 'LineWidth', 1);
yline(J_true * 0.95, 'k:', 'LineWidth', 1);
xlabel('Время, с');
ylabel('Оценка J, кг·м²');
title('DREM метод');
grid on;