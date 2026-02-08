create database itheima;

use itheima;
use itcast;





--  insert优化
-- mysql --local-infile -u root -p

select @@local_infile;
set global local_infile = 1;

load data local infile '/ /' into table tb_user fields terminated by ',' lines terminated by '\n';

CREATE TABLE `tb_user` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `username` VARCHAR(50) NOT NULL,
  `password` VARCHAR(50) NOT NULL,
  `name` VARCHAR(20) NOT NULL,
  `birthday` DATE DEFAULT NULL,
  `sex` CHAR(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_user_username` (`username`)
) ENGINE=INNODB DEFAULT CHARSET=utf8 ;













-- order by 优化
use itcast;
show index from tb_user;
drop index idx_user_phone on tb_user;

explain select id, age, phone from tb_user order by age;
explain select id, age, phone from tb_user order by age, phone;
explain select id, age, phone from tb_user order by age desc, phone desc;
explain select id, age, phone from tb_user order by phone desc, age desc;
explain select id, age, phone from tb_user order by age asc, phone desc;
explain select id, age, phone from tb_user order by age asc, phone asc;

create index idx_user_age_phone on tb_user(age,phone);
create index idx_user_age_pho_ad on tb_user(age asc, phone desc );

show variables like 'sort_buffer_size';









-- group by 优化
show index from tb_user;
drop index idx_user_age_phone on tb_user;

explain select profession,count(*) from tb_user group by profession ;
explain select age,count(*) from tb_user group by age ;
explain select profession,age,count(*) from tb_user group by profession, age ;
explain select age,count(*) from tb_user where profession = '软件工程' group by age ;

create index idx_user_pro_age_sta on tb_user(profession,age,status);


















-- limit优化
-- select * from tb_sku limit 9000000,10;

-- select id from tb_sku order by id limit 9000000,10;
-- select s.* from tb_sku s, (select id from tb_sku order by id limit 9000000,10) a where s.id = a.id;













-- count优化

-- select count(*) from tb_sku;

select count(*) from tb_user;

select count(profession) from tb_user;

-- update tb_user set profession = null where id = 24;

select count(id) from tb_user;
select count(null) from tb_user;
select count(not null) from tb_user;


select count(1) from tb_user;
-- innoDB会遍历整张表，每一个返回放入一个1

-- count(字段) < count(id) < count(1) ≈ count(*)










-- update 优化

show tables ;

select * from course;

update course set name = 'SpringBoot' where name = 'PHP'; -- 表锁

create index idx_course_name on course(name);
update course set name = 'SpringBoot' where name = 'PHP'; -- 加入idx_course_name,行锁
-- 避免行锁升级为表锁，降低并发性性能
-- 索引失效也会导致行锁升级为表锁






create table course(
    id int comment '',
    name varchar(50) comment '课程名称'
) comment '课程表';
insert into course(id,name) values (1,'Java'),(2,'PHP'),(3,'MySQL'),(4,'Hadoop');











