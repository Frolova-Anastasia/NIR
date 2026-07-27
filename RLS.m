% RLS метод на нормированных данных
lambda = 0.99;
J_hat_rls = zeros(length(t), 1);
J_hat_rls(1) = 0.001;
P = 1000;

for k = 2:length(t)
    epsilon = y_norm(k) - phi_norm(k) * J_hat_rls(k-1);
    denom = lambda + phi_norm(k)^2 * P;
    if denom > 1e-10
        P = (1/lambda) * (P - (P^2 * phi_norm(k)^2) / denom);
    end
    J_hat_rls(k) = J_hat_rls(k-1) + P * phi_norm(k) * epsilon;
    
    if J_hat_rls(k) < 0
        J_hat_rls(k) = 0.0001;
    end
end

final_error = abs(J_hat_rls(end) - J_true) / J_true * 100;
disp(['Конечная ошибка RLS: ' num2str(final_error) '%']);

idx_5pct = find(abs(J_hat_rls - J_true) <= 0.05 * J_true, 1, 'first');
if ~isempty(idx_5pct)
    t_conv_rls = t(idx_5pct);
    disp(['Сходимость за ' num2str(t_conv_rls) ' с']);
else
    t_conv_rls = NaN;
    disp(['Последнее Ĵ = ' num2str(J_hat_rls(end))]);
end

figure('Name', 'RLS метод (нормализованный)');
plot(t, J_hat_rls, 'g-', 'LineWidth', 1.5); hold on;
yline(J_true, 'r--', 'LineWidth', 1.5);
yline(J_true * 1.05, 'k:', 'LineWidth', 1);
yline(J_true * 0.95, 'k:', 'LineWidth', 1);
xlabel('Время, с');
ylabel('Оценка J, кг·м²');
title('RLS метод');
grid on;