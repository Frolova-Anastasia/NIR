% Градиентный метод на нормированных данных
gamma_grad = 0.5;  % теперь можно маленький
J_hat_grad = zeros(length(t), 1);
J_hat_grad(1) = 0.001;

for k = 2:length(t)
    error = y_norm(k) - phi_norm(k) * J_hat_grad(k-1);
    J_hat_grad(k) = J_hat_grad(k-1) + gamma_grad * phi_norm(k) * error * dt;
    
    if J_hat_grad(k) < 0
        J_hat_grad(k) = 0.0001;
    end
end

% Возвращаем к исходному масштабу (умножаем обратно)
J_hat_grad_orig = J_hat_grad * phi_rms / phi_rms;  % так как нормировка обратна
% На самом деле J не меняется при такой нормировке! Проверим:

final_error = abs(J_hat_grad(end) - J_true) / J_true * 100;
disp(['Конечная ошибка градиентного метода: ' num2str(final_error) '%']);

idx_5pct = find(abs(J_hat_grad - J_true) <= 0.05 * J_true, 1, 'first');
if ~isempty(idx_5pct)
    t_conv_grad = t(idx_5pct);
    disp(['Сходимость за ' num2str(t_conv_grad) ' с']);
else
    t_conv_grad = NaN;
    disp(['Последнее Ĵ = ' num2str(J_hat_grad(end))]);
end

figure('Name', 'Градиентный метод (нормализованный)');
plot(t, J_hat_grad, 'b-', 'LineWidth', 1.5); hold on;
yline(J_true, 'r--', 'LineWidth', 1.5);
yline(J_true * 1.05, 'k:', 'LineWidth', 1);
yline(J_true * 0.95, 'k:', 'LineWidth', 1);
xlabel('Время, с');
ylabel('Оценка J, кг·м²');
title('Градиентный метод');
grid on;