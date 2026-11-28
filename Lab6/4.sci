clear; clc; clf;

// Khởi tạo trục tần số góc w trong khoảng [-pi, pi]
w = linspace(-%pi, %pi, 1000);

// Tính đáp ứng tần số H(e^jw) theo công thức giải tích
// H(e^jw) = 1 / (1 + 0.1*e^(-jw) + 0.2*e^(-j2w))
H = 1 ./ (1 + 0.1 * exp(-%i * w) + 0.2 * exp(-2 * %i * w));

// Tính phổ biên độ và phổ pha
mag_H = abs(H);
phase_H = atan(imag(H), real(H));

// ==========================================================
// VẼ ĐỒ THỊ TRÊN CÙNG MỘT CỬA SỔ (1 HÀNG, 2 CỘT)
// ==========================================================

// 1. Phổ biên độ |H(e^jw)|
subplot(1, 2, 1);
plot(w, mag_H, 'b-', 'LineWidth', 2);
title('$\text{Phổ biên độ } |H(e^{j\omega})|$');
xlabel('$\omega \text{ (rad/mẫu)}$');
ylabel('Biên độ');
xgrid();

// 2. Phổ pha của H(e^jw)
subplot(1, 2, 2);
plot(w, phase_H, 'r-', 'LineWidth', 2);
title('$\text{Phổ pha } \angle H(e^{j\omega})$');
xlabel('$\omega \text{ (rad/mẫu)}$');
ylabel('Pha (rad)');
xgrid();
