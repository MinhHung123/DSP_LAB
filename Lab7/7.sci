clc; clear;

// Hàm tính tích chập tuyến tính sử dụng FFT và kỹ thuật zero-padding
function y = fft_convolution(x, h)
    // Chuyển đổi đầu vào thành vector hàng để tránh lỗi ghép mảng
    x = x(:).';
    h = h(:).';

    // Lấy độ dài của hai chuỗi đầu vào
    Nx = length(x);
    Nh = length(h);

    // Độ dài của chuỗi tích chập tuyến tính đầu ra
    N = Nx + Nh - 1;

    // Chèn thêm các số 0 (zero-padding) để hai chuỗi đạt cùng độ dài N
    x_padded = [x, zeros(1, N - Nx)];
    h_padded = [h, zeros(1, N - Nh)];

    // Tính biến đổi FFT của hai chuỗi đã chèn số 0
    X = fft(x_padded);
    H = fft(h_padded);

    // Nhân từng phần tử tương ứng trong miền tần số
    Y = X .* H;

    // Biến đổi ngược IFFT và lấy phần thực để loại bỏ sai số phần ảo rất nhỏ
    y = real(ifft(Y));

    // Cắt đúng độ dài N
    y = y(1:N);
endfunction

// ========================================================
// Chương trình chính: Chạy thử nghiệm và đối chiếu với conv
// ========================================================
x = [1, 2, 3, 4];
h = [1, 1, 1];

y_fft = fft_convolution(x, h);
y_conv = conv(x, h);

// Hiển thị kết quả ra Console
disp("Input sequence x:", x);
disp("Input sequence h:", h);
disp("Convolution using fft_convolution:", y_fft);
disp("Convolution using conv:", y_conv);

// Kiểm tra độ chính xác giữa hai phương pháp
if max(abs(y_fft - y_conv)) < 1e-10 then
    disp("Verification: The results match within numerical precision.");
else
    disp("Verification: Results differ.");
end
