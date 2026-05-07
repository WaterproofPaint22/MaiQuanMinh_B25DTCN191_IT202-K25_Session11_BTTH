I. Phân tích và thiết kế

1. Phân tích dữ liệu đầu vào / đầu ra (i/o):

Dữ liệu đầu vào: cần 4 tham số là p_patientId, p_medicineId, p_quantity và p_discountCode.

Dữ liệu đầu ra: sử dụng 1 tham số đầu ra là p_statusMessage.

Lý do dùng tham số out: ứng dụng backend cần biết kết quả xử lý (thành công hay thất bại vì thiếu hàng) để hiển thị popup cho người dùng. tham số out đóng vai trò như một "chiếc hộp rỗng" để database nhét câu thông báo vào và gửi ngược lại cho backend, giúp hệ thống giao tiếp hai chiều hoàn hảo.

2. Thiết kế luồng xử lý logic:

Bước 1: Khai báo 3 biến cục bộ (v_currentStock, v_unitPrice, v_finalAmount) để làm bộ nhớ tạm lưu tồn kho, giá thuốc và tổng tiền.

Bước 2: Dùng lệnh select...into để đọc tồn kho và giá của loại thuốc tương ứng từ bảng medicines, rồi gán vào 2 biến cục bộ v_currentStock và v_unitPrice.

Bước 3: Kiểm tra chốt chặn tồn kho bằng lệnh if. Nếu p_quantity lớn hơn v_currentStock, lập tức gán thông báo lỗi vào p_statusMessage và kết thúc luồng.

Bước 4: Nếu tồn kho đủ, hệ thống tự động tính tiền: v_finalAmount = p_quantity * v_unitPrice.

Bước 5: Kiểm tra mã giảm giá bằng lệnh if. nếu p_discountCode bằng 'NV-RIKKEI', chia đôi v_finalAmount (các trường hợp null hoặc mã sai sẽ bị bỏ qua, giữ nguyên giá gốc).

Bước 6: Dùng lệnh update để trừ đi p_quantity trong bảng medicines.

Bước 7: Dùng lệnh update để cộng dồn v_finalAmount vào cột total_due trong bảng patient_invoices.

Bước 8: Gán thông báo thành công vào p_statusMessage.