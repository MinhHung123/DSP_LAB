clear; clc; close;

// Khởi tạo thông số tín hiệu
N = 20;
n = 0:N-1; // n chạy từ 0 đến 19
x = sin(2 * %pi * 2 * n / N);

// ==========================================
// a. Phác họa đồ thị của tín hiệu với 0 <= n <= 19
// ==========================================
scf(0); // Tạo cửa sổ đồ thị thứ nhất
plot2d3(n, x); // Vẽ dạng xung rời rạc (stem)
plot(n, x, 'ro'); // Đánh dấu các điểm mẫu bằng vòng tròn đỏ
xgrid(); // Bật lưới tọa độ
title("Đồ thị tín hiệu rời rạc x(n) = sin(4*pi*n / 20)", "fontsize", 3);
xlabel("Chỉ số mẫu n", "fontsize", 2);
ylabel("Biên độ x(n)", "fontsize", 2);

// ==========================================
// b. Tìm các hệ số DFT X(k) với 0 <= k <= 19
// ==========================================

// Cách 1: Tính trực tiếp theo công thức định nghĩa DFT
// X(k) = tổng_{n=0}^{N-1} x(n) * exp(-j * 2*pi * k * n / N)
k = 0:N-1;
W = exp(-%i * 2 * %pi * (k' * n) / N); // Ma trận hạt nhân DFT kích thước 20x20
X_cong_thuc = W * x';

// Cách 2: Sử dụng hàm tích hợp sẵn fft() trong Scilab
X_fft = fft(x);

// Làm tròn các sai số dấu phẩy động rất nhỏ (cỡ 10^-15) về 0 để dễ quan sát
X_clean = clean(X_cong_thuc);

// Hiển thị kết quả ra Console
mprintf("Các hệ số DFT X(k) với 0 <= k <= 19:\n");
mprintf("--------------------------------------\n");
for idx = 1:N
    mprintf("X(%2d) = %6.2f + (%6.2f)i\n", idx-1, real(X_clean(idx)), imag(X_clean(idx)));
end

// (Tùy chọn) Vẽ phổ biên độ |X(k)|
scf(1);
plot2d3(k, abs(X_clean));
plot(k, abs(X_clean), 'bo');
xgrid();
title("Phổ biên độ |X(k)| của tín hiệu", "fontsize", 3);
xlabel("Chỉ số tần số k", "fontsize", 2);
ylabel("|X(k)|", "fontsize", 2);
