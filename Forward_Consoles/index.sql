select * from tb_user where name = '白起';

use itcast;

show profiles;

show profile for query 16;
show profile cpu for query 16;

-- 执行计划
desc select * from tb_user where id = 1;
explain select * from tb_user where id = 1;

select count(*) from tb_user;

-- linux    select * from tb_user where id = 1\G;

-- 索引 最左前缀法则 最左边列必须存在
select * from tb_user where profession = '软件工程' and age = 31 and status = '0';

explain select * from tb_user where profession = '软件工程' and age = 31 and status = '0';

explain select * from tb_user where profession = '软件工程' and age = 31 ;

explain select * from tb_user where profession = '软件工程';

explain select * from tb_user where age = 31 and status = '0';

explain select * from tb_user where status = '0';

explain select * from tb_user where profession = '软件工程' and status = '0';

explain select * from tb_user where age = 31 and status = '0' and profession = '软件工程' ;

--
select * from tb_user where profession = '软件工程' and age > 30 and status = '0';

-- 允许的情况下，better_use_ >= 否则索引会失效
explain select * from tb_user where profession = '软件工程' and age > 30 and status = '0';
explain select * from tb_user where profession = '软件工程' and age >= 30 and status = '0';

--
show index from tb_user;

-- 进行运算会导致索引失效
select * from tb_user where phone = '17799990015';
explain select * from tb_user where phone = '17799990015';

select * from tb_user where substring(phone, 10, 2) = '15';
explain select * from tb_user where substring(phone, 10, 2) = '15';

-- 索引 需要规范
select * from tb_user where phone = '17799990015';
explain select * from tb_user where phone = '17799990015';

select * from tb_user where phone = 17799990015;
explain select * from tb_user where phone = 17799990015;



-- 头部模糊匹配会导致索引失效
select * from tb_user where profession like '软件%';
explain select * from tb_user where profession like '软件%';

explain select * from tb_user where profession like '%工程';
explain select * from tb_user where profession like '%工程%';

-- or 需要都有索引才会生效
select * from tb_user where id = 10 or age = 23;
explain select * from tb_user where id = 10 or age = 23;

explain select * from tb_user where phone = '17799990001' or age = 23;

create index idx_user_age on tb_user(age);
drop index idx_user_age on tb_user;




-- 评估全表查询比索引快时，索引生效

select * from tb_user where phone >= '17799990020';
explain select * from tb_user where phone >= '17799990020';

explain select * from tb_user where phone >= '17799990000';
explain select * from tb_user where phone >= '17799990013';

explain select * from tb_user where profession is null;
explain select * from tb_user where profession is not null;

update tb_user set profession = null;



-- SQL提示
--
explain select * from tb_user where profession = '软件工程';

create index idx_user_pro on tb_user(profession);
drop index idx_user_pro on tb_user;

explain select * from tb_user use index(idx_user_pro) where profession = '软件工程';
explain select * from tb_user use index(idx_user_pro_age_sta) where profession = '软件工程';

explain select * from tb_user ignore index(idx_user_pro) where profession = '软件工程';
explain select * from tb_user ignore index(idx_user_pro_age_sta) where profession = '软件工程';

explain select * from tb_user force index(idx_user_pro_age_sta) where profession = '软件工程';


-- 覆盖索引 --减少select * 使用
show index from tb_user;

select * from tb_user where profession = '软件工程' and age = 31 and status = '0';

explain select * from tb_user where profession = '软件工程' and age = 31 and status = '0';
explain select id,profession from tb_user where profession = '软件工程' and age = 31 and status = '0';
explain select id,profession,age from tb_user where profession = '软件工程' and age = 31 and status = '0';
explain select id,profession,age,status from tb_user where profession = '软件工程' and age = 31 and status = '0';
explain select id,profession,age,status,name from tb_user where profession = '软件工程' and age = 31 and status = '0';

-- Using index condition 表示查询使用了索引，但是需要回表查询
-- Using where; Using index condition 表示需要的数据在索引中有，不需要回表查询



-- 前缀索引
-- 选择性越高效率越高
-- 文本比较大的时候
select count(*) from tb_user;

select count(email) from tb_user ;

select count(distinct email) from tb_user;

select count(distinct email)/count(*) from tb_user;

select count(distinct substring(email,1,10))/count(*) from tb_user;

select count(distinct substring(email,1,9))/count(*) from tb_user;
select count(distinct substring(email,1,8))/count(*) from tb_user;
select count(distinct substring(email,1,6))/count(*) from tb_user;
select count(distinct substring(email,1,5))/count(*) from tb_user;

select count(distinct substring(email,1,4))/count(*) from tb_user;

show index from tb_user;
drop index idx_user_pro on tb_user;

create index idx_email_5 on tb_user(email(5));

explain select * from tb_user where email = 'daqiao666@sina.com';




-- 联合索引
show index from tb_user;

explain select id,phone,name from tb_user where phone = '17799990010' and name = '韩信';

explain select id,phone,name from tb_user use index(idx_user_phone_name) where phone = '17799990010' and name = '韩信';
-- Using index 不用回表查询
create unique index idx_user_phone_name on tb_user(phone,name);
drop index idx_user_phone_name on tb_user;









