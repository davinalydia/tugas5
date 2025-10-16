-- Tambahkan kolom status_pembayaran
ALTER TABLE pembayaran ADD status_pembayaran VARCHAR(25);

-- Trigger untuk mengecek total pembayaran sebelum insert
DELIMITER $$

CREATE TRIGGER cek_pembayaran 
BEFORE INSERT ON pembayaran
FOR EACH ROW
BEGIN
    DECLARE total_bayar DECIMAL(10,2);
    DECLARE total_pesanan DECIMAL(10,2);

    -- Hitung total pembayaran sebelumnya untuk pesanan tersebut
    SELECT SUM(jumlah) INTO total_bayar 
    FROM pembayaran 
    WHERE pesanan_id = NEW.pesanan_id;

    -- Ambil total pesanan
    SELECT total INTO total_pesanan 
    FROM pesanan 
    WHERE id = NEW.pesanan_id;

    -- Jika total pembayaran cukup, ubah status menjadi 'Lunas'
    IF (COALESCE(total_bayar,0) + NEW.jumlah) >= total_pesanan THEN
        SET NEW.status_pembayaran = 'Lunas';
    ELSE
        SET NEW.status_pembayaran = 'Belum Lunas';
    END IF;
END $$

DELIMITER ;
