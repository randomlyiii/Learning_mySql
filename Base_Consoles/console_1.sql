insert into employee(id, workno, name, gender, age, idcard, entrydate) value (1, '1', 'Itcast', '男', 10, '123456789012345678', '2000-01-01') ;

select  * from employee;

insert into employee values (2,'2','张无忌','男',18,'123456789012345678','2005-01-01');

insert into employee values (3,'3','韦一笑','男',38,'123456789012345678','2005-01-01'),(4,'4','赵敏','女',18,'123456789012345678','2005-01-01');

delete from employee where gender = '女';

delete from employee ;




update employee set name = 'itheima';
update employee set name = '小昭', gender = '女';
update employee set entrydate = '2008-01-01';

delete from employee where gender = '女';
delete from employee;
























-- 查询数据 ---------------
drop table employee; drop table emp;
-- 数据准备 -------------
create table emp(
    id           int comment '编号',
    workno       varchar(10) comment '工号',
    name         varchar(10) comment '姓名',
    gender       char(1) comment '性别',
    age          tinyint unsigned comment '年龄',
    idcard       char(18) comment '身份证号',
    workaddresss varchar(50) comment '工作地址',
    entrydate    date comment '入职时间'
) comment '员工表';


insert into emp (id, workno, name, gender, age, idcard, workaddresss, entrydate)
values (1, '1', '柳岩', '女', 20, '123456789012345678', '北京', '2000-01-01'),
       (2, '2', '张无忌', '男', 18, '123456789012345678', '北京', '2005-09-01'),
       (3, '3', '韦一笑', '男', 38, '123456789012345678', '上海', '2005-08-01'),
       (4, '4', '赵敏', '女', 18, '123456789012345678', '北京', '2009-12-01'),
       (5, '5', '小昭', '女', 16, '123456789012345678', '上海', '2007-07-01'),
       (6, '6', '杨潇', '男', 28, '123456789012345678', '北京', '2006-01-01'),
       (7, '7', '范瑶', '男', 40, '123456789012345678', '北京', '2005-05-01'),
       (8, '8', '黛绮丝', '女', 38, '123456789012345678', '天津', '2015-05-01'),
       (9, '9', '范亮亮', '女', 45, '123456789012345678', '北京', '2010-04-01'),
       (10, '10', '陈友谅', '男', 53, '123456789012345678', '上海', '2011-01-01'),
       (11, '11', '张士诚', '男', 55, '123456789012345678', '江苏', '2015-05-01'),
       (12, '12', '常遇春', '男', 32, '123456789012345678', '北京', '2004-02-01'),
       (13, '13', '张三丰', '男', 88, '123456789012345678', '江苏', '2020-11-01'),
       (14, '14', '灭绝', '女', 65, '123456789012345678', '西安', '2019-05-01'),
       (15, '15', '胡青牛', '男', 70, '123456789012345678', '西安', '2018-04-01'),
       (16, '16', '周芷若', '女', 18, null, '北京', '2012-06-01');

update emp set idcard = '12345678901234567X' where name = '胡青牛';

-- 查询需求

-- 基本查询
-- 1.查询指定字段
select name,workno,age from emp;


-- 2.查询所有字段
select id, workno, name, gender, age, idcard, workaddresss, entrydate from emp;

select * from emp;


-- 3.查询所有员工的工作地址, 起别名
select workaddresss as '工作地址' from emp;
select workaddresss '工作地址' from emp;


-- 4.查询上班地址，不重复
select distinct workaddresss '工作地址' from emp;



-- 条件查询
-- 1.
select * from emp where age = 88;

-- 2.
select * from emp where age < 20;

-- 3.
select * from emp where age <= 20;

-- 4.
select * from emp where idcard is null;

-- 5.
select * from emp where idcard is not null;

-- 6
select * from emp where age != 88;


-- 7.
select * from emp where age >= 15 && age <= 20;
select * from emp where age >= 15 and age <= 20;
select * from emp where age >= 15 and age <= 20;

select * from emp where age between 15 and 20;

-- 8.
select * from emp where gender = '女' and age < 25;

-- 9.
select * from emp where age = 18 or age = 20 or age = 40;
select * from emp where age in(18,20,40);

-- 10.
select * from emp where name like '__';

-- 11.
select * from emp where idcard like '%X';
select * from emp where idcard like '_________________X';





-- 聚合函数
-- 1.
select count(*) from emp;
select count(idcard) from emp;


-- 2.
select avg(age) from emp;



-- 3.
select max(age) from emp;

-- 4.
select min(age) from emp;


-- 5.
select sum(age) from emp where workaddresss = '西安';


-- 分组查询
-- 1.
select gender,count(*) from emp group by gender ;

-- 2.
select gender,avg(age) from emp group by gender ;

-- 3.
select workaddresss,count(*) address_count from emp where age < 45 group by workaddresss having address_count >= 3;








-- 排序查询
-- 1.
select * from emp order by age asc ;
select * from emp order by age desc ;

select * from emp order by age;

-- 2.
select * from emp order by entrydate desc ;

-- 3.
select * from emp order by age asc, entrydate desc;

select * from emp order by age asc, entrydate asc;





-- 分页查询
-- 1.
select * from emp limit 0, 10;

select * from emp limit 10;


-- 2.
select * from emp limit 10, 10;





-- DQL 语句练习
-- 1.
select * from emp where gender = '女' and age in(20,21,22,23);

-- 2.
select * from emp where gender = '男' and age between 20 and 40 and name like '___';
select * from emp where gender = '男' and ( age between 20 and 40 ) and name like '___';
-- 3.
select gender, count(*) from emp where age < 60 group by gender;

-- 4.
select name, age, entrydate from emp where age <= 35 order by age asc, entrydate desc;

-- 5.
select * from emp where gender = '男' and ( age between 20 and 40 ) order by age asc, entrydate asc limit 5 ;

















