clc;
clear;
close all;

% ==============================
% Лабораторна робота №5
% Варіант 2
% Дослідження стійкості замкнутої системи
% ==============================

a1 = 7;
a2 = 6;
a3 = 8;

b0 = 2;
b1 = 1;
b2 = 0;

T = 20;

% Частотний діапазон
w = 0.001:0.001:5;
p = 1i*w;

% Передавальна функція прямого зв'язку
Wpz = ((b2.*p.^2 + b1.*p + b0).*exp(-p)) ./ ...
      (a3.*p.^3 + a2.*p.^2 + a1.*p + 1);

% =====================================================
% 1-й випадок: Wzz = k + 1/(Tp)
% =====================================================

k = 1;

Wzz1 = k + 1./(T.*p);
Wrs1 = Wpz .* Wzz1;

figure;
plot(real(Wrs1), imag(Wrs1), 'LineWidth', 1.5);
hold on;
plot(-1, 0, 'ro', 'MarkerSize', 8, 'LineWidth', 2);
grid on;
xlabel('Re');
ylabel('Im');
title('Годограф Найквіста для першого випадку, k = 1');

% D-розбиття за параметром k
wD = -5:0.001:5;
wD(wD == 0) = [];
pD = 1i*wD;

A = a3.*pD.^3 + a2.*pD.^2 + a1.*pD + 1;
B = b2.*pD.^2 + b1.*pD + b0;

kD = - (T.*pD.*A + B.*exp(-pD)) ./ ...
       (T.*pD.*B.*exp(-pD));

figure;
plot(real(kD), imag(kD), 'LineWidth', 1.5);
grid on;
xlabel('Re(k)');
ylabel('Im(k)');
title('D-розбиття за параметром k');

% Перевірка межі стійкості для першого випадку
k_boundary = 1.5024;

Wzz1_boundary = k_boundary + 1./(T.*p);
Wrs1_boundary = Wpz .* Wzz1_boundary;

figure;
plot(real(Wrs1_boundary), imag(Wrs1_boundary), 'LineWidth', 1.5);
hold on;
plot(-1, 0, 'ro', 'MarkerSize', 8, 'LineWidth', 2);
grid on;
xlabel('Re');
ylabel('Im');
title('Годограф Найквіста на межі стійкості, k = 1.5024');

% =====================================================
% 2-й випадок: Wzz = k1
% =====================================================

k1 = 1;

Wzz2 = k1;
Wrs2 = Wpz .* Wzz2;

figure;
plot(real(Wrs2), imag(Wrs2), 'LineWidth', 1.5);
hold on;
plot(-1, 0, 'ro', 'MarkerSize', 8, 'LineWidth', 2);
grid on;
xlabel('Re');
ylabel('Im');
title('Годограф Найквіста для другого випадку, k1 = 1');

% D-розбиття за параметром k1
pD = 1i*wD;

A = a3.*pD.^3 + a2.*pD.^2 + a1.*pD + 1;
B = b2.*pD.^2 + b1.*pD + b0;

k1D = - A ./ (B.*exp(-pD));

figure;
plot(real(k1D), imag(k1D), 'LineWidth', 1.5);
grid on;
xlabel('Re(k1)');
ylabel('Im(k1)');
title('D-розбиття за параметром k1');

% Перевірка межі стійкості для другого випадку
k1_boundary = 1.5234;

Wrs2_boundary = Wpz .* k1_boundary;

figure;
plot(real(Wrs2_boundary), imag(Wrs2_boundary), 'LineWidth', 1.5);
hold on;
plot(-1, 0, 'ro', 'MarkerSize', 8, 'LineWidth', 2);
grid on;
xlabel('Re');
ylabel('Im');
title('Годограф Найквіста на межі стійкості, k1 = 1.5234');