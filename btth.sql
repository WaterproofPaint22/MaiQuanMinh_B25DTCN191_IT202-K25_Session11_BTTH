-- Triển khai code

delimiter //

create procedure processPrescription(
    in p_patientId int,
    in p_medicineId int,
    in p_quantity int,
    in p_discountCode varchar(50),
    out p_statusMessage varchar(255)
)
begin
    declare v_currentStock int;
    declare v_unitPrice decimal(18,2);
    declare v_finalAmount decimal(18,2);

    select stock, price into v_currentStock, v_unitPrice
    from medicines
    where medicine_id = p_medicineId;

    if p_quantity > v_currentStock then
        set p_statusMessage = 'Thất bại: Kho không đủ thuốc';
    else
        set v_finalAmount = p_quantity * v_unitPrice;

        if p_discountCode = 'NV-RIKKEI' then
            set v_finalAmount = v_finalAmount * 0.5;
        end if;

        update medicines
        set stock = stock - p_quantity
        where medicine_id = p_medicineId;

        update patient_invoices
        set total_due = total_due + v_finalAmount
        where patient_id = p_patientId;

        set p_statusMessage = 'Thành công: Đã xử lý đơn thuốc';
    end if;
end //

delimiter ;

-- Kiểm thử

call processPrescription(1, 1, 10, null, @status1);
select @status1 as ketQua1;

call processPrescription(2, 1, 20, 'NV-RIKKEI', @status2);
select @status2 as ketQua2;

call processPrescription(3, 2, 10, null, @status3);
select @status3 as ketQua3;