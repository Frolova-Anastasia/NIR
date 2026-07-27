% График скорости
figure(1);
plot(out.tout, out.omega, 'b-', 'LineWidth', 1.5);
xlabel('Время, с');
ylabel('Угловая скорость, рад/с');
title('Скорость двигателя');
grid on;

% График напряжения
figure(2);
plot(out.tout, out.U, 'r-', 'LineWidth', 1.5);
xlabel('Время, с');
ylabel('Напряжение, В');
title('Входной сигнал U(t)');
grid on;

% Если хотите оба на одном графике
figure(3);
yyaxis left;
plot(out.tout, out.omega, 'b-');
ylabel('Скорость, рад/с');
yyaxis right;
plot(out.tout, out.U, 'r-');
ylabel('Напряжение, В');
xlabel('Время, с');
title('Скорость и напряжение');
grid on;