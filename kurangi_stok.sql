DELIMITER $$

CREATE TRIGGER trig_kurangi_stok
AFTER INSERT ON pesanan_items -- misal tabel ini menyimpan item pesanan
FOR EACH ROW
BEGIN
    -- Panggil procedure untuk mengurangi stok produk
    CALL kurangi_stok(NEW.produk_id, NEW.jumlah);
END $$

DELIMITER ;
