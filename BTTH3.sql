-- thống kê số khóa học mỗi giảng viên
select 
    t.full_name as teacher_name,
    count(c.id) as so_khoa_hoc
from teachers t
left join courses c on t.id = c.teacher_id
group by t.id;

-- tổng doanh thu mỗi khóa học
select 
    c.course_name,
    count(e.id) * c.tuition_fee as tong_doanh_thu
from courses c
left join enrollments e on c.id = e.course_id
group by c.id;

-- sinh viên đăng ký từ 3 khóa trở lên
select 
    s.full_name,
    count(e.course_id) as so_mon
from students s
join enrollments e on s.id = e.student_id
group by s.id
having count(e.course_id) >= 3;

-- khóa học có điểm trung bình < 5
select 
    c.course_name,
    avg(e.score) as diem_trung_binh
from courses c
join enrollments e on c.id = e.course_id
where e.score is not null
group by c.id
having avg(e.score) < 5;