DELIMITER //

CREATE PROCEDURE sp_classify_student(
	IN p_diem_tb DECIMAL(4,2),
    OUT p_xep_loai VARCHAR(20)
)
BEGIN
	DECLARE v_ket_qua_tam VARCHAR(20);
    CASE
		WHEN p_diem_tb >= 8.0 THEN
			SET v_ket_qua_tam = 'Giỏi';
		WHEN p_diem_tb >= 6.5 THEN
			SET v_ket_qua_tam = 'Khá';
		WHEN p_diem_tb >= 5.0 THEN
			SET v_ket_qua_tam = 'Trung Bình';
		ELSE
			SET v_ket_qua_tam = 'Yếu';
		END CASE;
        
        SET p_xep_loai = v_ket_qua_tam;
END //

DELIMITER ;

CALL sp_classify_student(7.5, @kq);
SELECT @kq AS KetQuaXepLoai;