DELIMITER $$

CREATE PROCEDURE kurangi_stok(
    IN p_produk_id INT,
    IN p_jumlah INT
)
BEGIN
    UPDATE produk
    SET stok = stok - p_jumlah
    WHERE id = p_produk_id;
END $$

DELIMITER ;
