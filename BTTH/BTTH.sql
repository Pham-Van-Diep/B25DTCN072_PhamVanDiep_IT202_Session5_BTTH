select total_amount, status, note, created_at,
-- Cột ảo Alert_Level
 case
		when total_amount > 4000000 then 'Nguy hiểm'
        else 'Bình thường'
	end as Alert_Level

from Orders 
where 
	-- Khoảng giá trị
	total_amount between 2000000 and 5000000
    -- Loại trừ CANCELLED
    and status != 'CANCELLED'
    -- Bộ lọc kép 
    and (note like '%gấp%' or user_id is null)
    -- Sắp xếp đắt nhất lên đầu
	order by total_amount desc
    -- Phân trang
    limit 20 offset 40;