% Проверяем, что данные есть
whos out

% Смотрим поля
fieldnames(out)

% Извлекаем данные
t = out.tout;
omega = out.omega;
U = out.U;

% Если I в структуре
if isstruct(out.I)
    I = out.I.signals.values;
else
    I = out.I;
end

% Проверяем размеры
disp(['Длина t: ' num2str(length(t))]);
disp(['Длина omega: ' num2str(length(omega))]);
disp(['Длина I: ' num2str(length(I))]);