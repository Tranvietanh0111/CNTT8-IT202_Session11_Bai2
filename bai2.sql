call addinventory(10, -500);
/*
lỗi xảy ra vì lệnh update thực hiện phép toán cộng đại số thuần túy (+ p_quantity). 
khi truyền số âm phép cộng biến thành phép trừ 
làm giảm số lượng tồn kho mà hệ thống không hề có cơ chế ngăn chặn.
*/
drop procedure if exists addinventory;
delimiter //

create procedure addinventory(in p_item_id int, in p_quantity int)
begin
    if p_quantity <= 0 then
        signal sqlstate '45000'
        set message_text = 'so luong nhap kho phai lon hon 0!';
    else
        update inventory
        set stock_quantity = stock_quantity + p_quantity
        where item_id = p_item_id;
    end if;
end //

delimiter ;