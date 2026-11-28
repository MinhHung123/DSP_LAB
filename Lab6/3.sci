// 1. Phổ biên độ của x1(n)
subplot(2, 2, 1);
plot(w, mag_X1, 'b-', 'LineWidth', 2);
title('$\text{Phổ biên độ } |X_1(e^{j\omega})|$');
xlabel('$\omega \text{ (rad/mẫu)}$');
ylabel('Biên độ');
xgrid();

// 2. Phổ pha của x1(n)
subplot(2, 2, 2);
plot(w, phase_X1, 'r-', 'LineWidth', 2);
title('$\text{Phổ pha } \angle X_1(e^{j\omega})$');
xlabel('$\omega \text{ (rad/mẫu)}$');
ylabel('Pha (rad)');
xgrid();

// 3. Phổ biên độ của x2(n)
subplot(2, 2, 3);
plot(w, mag_X2, 'b-', 'LineWidth', 2);
title('$\text{Phổ biên độ } |X_2(e^{j\omega})|$');
xlabel('$\omega \text{ (rad/mẫu)}$');
ylabel('Biên độ');
xgrid();

// 4. Phổ pha của x2(n)
subplot(2, 2, 4);
plot(w, phase_X2, 'r-', 'LineWidth', 2);
title('$\text{Phổ pha } \angle X_2(e^{j\omega})$');
xlabel('$\omega \text{ (rad/mẫu)}$');
ylabel('Pha (rad)');
xgrid();
