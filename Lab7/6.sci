clc; clear;

// 1. Hàm tính tích chập vòng sử dụng DFT (fft / ifft)
function y = circ_conv_dft(x, h)
    N = length(x);
    // Kiểm tra hai chuỗi có cùng độ dài không
    if length(h) ~= N then
        error("Hai chuỗi đầu vào phải có cùng độ dài!");
    end
    
    // Chuyển đổi đầu vào thành vector hàng
    x = x(:).';
    h = h(:).';
    
    // Tính DFT của hai chuỗi
    X = fft(x);
    H = fft(h);
    
    // Nhân từng phần tử trong miền tần số và biến đổi ngược IDFT
    Y = X .* H;
    y = real(ifft(Y)); // Lấy phần thực để loại bỏ sai số phần ảo rất nhỏ
endfunction

// 2. Hàm tính tích chập vòng trực tiếp theo định nghĩa
function y = circ_conv_direct(x, h)
    N = length(x);
    // Kiểm tra hai chuỗi có cùng độ dài không
    if length(h) ~= N then
        error("Hai chuỗi đầu vào phải có cùng độ dài!");
    end
    
    // Chuyển đổi đầu vào thành vector hàng
    x = x(:).';
    h = h(:).';
    
    // Khởi tạo vector kết quả y gồm N phần tử 0
    y = zeros(1, N);
    
    // Thực hiện thuật toán tính trực tiếp
    for n = 0:N-1
        tong = 0;
        for m = 0:N-1
            // Dùng pmodulo để đảm bảo kết quả chia lấy dư luôn dương (0 đến N-1)
            idx = pmodulo(n - m, N);
            // Cộng dồn (cộng thêm 1 vào chỉ số vì mảng trong Scilab bắt đầu từ 1)
            tong = tong + x(m + 1) * h(idx + 1);
        end
        y(n + 1) = tong;
    end
endfunction

// ========================================================
// Chương trình chính: Chạy thử nghiệm và kiểm chứng kết quả
// ========================================================
x = [1, 2, 3, 4];
h = [1, 1, 1, 1];

y_dft = circ_conv_dft(x, h);
y_direct = circ_conv_direct(x, h);

// Hiển thị kết quả ra Console
disp("Input sequence x:", x);
disp("Input sequence h:", h);
disp("Circular convolution using DFT:", y_dft);
disp("Circular convolution directly:", y_direct);

// Kiểm tra xem hai kết quả có giống nhau không (cho phép sai số làm tròn cực nhỏ)
if max(abs(y_dft - y_direct)) < 1e-10 then
    disp("Verification: Both methods give the same result.");
else
    disp("Verification: Results differ.");
end
