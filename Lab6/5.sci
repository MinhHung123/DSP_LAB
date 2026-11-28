clear; clc; clf;

// Khởi tạo trục tần số góc w trong khoảng [-pi, pi]
w = linspace(-%pi, %pi, 1000);

// Tính X(e^jw) và H(e^jw)
X = 1 ./ (1 - 0.5 * exp(-%i * w));
H = 1 + exp(-%i * w);

// Tính Y(e^jw) = H(e^jw) * X(e^jw)
Y = H .* X;

// Tính phổ biên độ và phổ pha của Y(e^jw)
mag_Y = abs(Y);
phase_Y = atan(imag(Y), real(Y));

// ==========================================================
// VẼ ĐỒ THỊ TRÊN CÙNG MỘT CỬA SỔ (1 HÀNG, 2 CỘT)
// ==========================================================

// 1. Phổ biên độ |Y(e^jw)|
subplot(1, 2, 1);
plot(w, mag_Y, 'b-', 'LineWidth', 2);
title('$\text{Phổ biên độ } |Y(e^{j\omega})|$');
xlabel('$\omega \text{ (rad/mẫu)}$');
ylabel('Biên độ');
xgrid();

// 2. Phổ pha của Y(e^jw)
subplot(1, 2, 2);
plot(w, phase_Y, 'r-', 'LineWidth', 2);
title('$\text{Phổ pha } \angle Y(e^{j\omega})$');
xlabel('$\omega \text{ (rad/mẫu)}$');
ylabel('Pha (rad)');
xgrid();
