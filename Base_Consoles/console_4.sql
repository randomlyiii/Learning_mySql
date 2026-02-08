--
-- concat
select concat('Hello',' MySQL');

-- lower
select lower('Hello');

-- upper
select upper('Hello');

-- lpad
select lpad('01', 5, '-');

-- rpad
select rpad('01', 5, '-');

-- trim
select trim(' Hello  MySQL ');

-- substring
select substring('Hello MySQL', 1, 5);


-- 1.
update emp set workno = lpad(workno, 5, '0');






-- ceil
select ceil(1.1);

-- floor
select floor(1.9);

-- mod
select mod(3, 4);

-- rand 0-1
select rand();

-- round
select round(2.335, 2);


--
select rpad(round(rand()*1000000, 0), 6, '0');




-- 日期函数
-- curdate()
select curdate();

-- curtime()
select curtime();

-- now()
select now();

-- YEAR, MONTH, DAY
select YEAR(now());

select MONTH(now());

select DAY(now());

-- date_add
select date_add(now(), INTERVAL 70 MONTH );

-- datediff
select datediff('2021-10-01', '2021-12-01');


--
select name, datediff(curdate(), entrydate) as 'entrydays' from emp order by entrydays desc;





-- 流程控制函数
-- if
select if(false, 'OK', 'ERROR');

-- ifnull
select ifnull('OK', 'Default');

select ifnull('', 'Default');

select ifnull(null, 'Default');


-- case when then else end
--
select
    name,
    ( case workaddresss when '北京' then '一线城市' when '上海' then '一线城市' else '二线城市' end ) as '工作地址'
from emp;



--


--

create table score(
    id int comment 'ID',
    name varchar(20) comment '姓名',
    math int comment '数学',
    english int comment '英语',
    chinese int comment '语文'
) comment '学员成绩表';
insert into score(id, name, math, english, chinese) VALUES (1, 'Tom', 67, 88, 95),(2, 'Rose', 23, 66, 90),(3, 'Jack', 56, 98, 76);

--
select
    id,
    name,
    ( case when math >= 85 then '优秀' when math >= 60 then '及格' else '不及格' end ) '数学',
    ( case when english >= 85 then '优秀' when english >= 60 then '及格' else '不及格' end ) '英语',
    ( case when chinese >= 85 then '优秀' when chinese >= 60 then '及格' else '不及格' end ) '语文'
from score;














