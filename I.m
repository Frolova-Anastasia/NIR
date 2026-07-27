figure;
plot(t, I, 'g-');
xlabel('Время, с');
ylabel('I, А');
title('Ток якоря');
grid on;
disp(['Максимальный ток: ' num2str(max(I)) ' А']);