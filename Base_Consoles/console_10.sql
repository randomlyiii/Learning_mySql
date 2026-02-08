-- 查询建表语句    --- 默认存储引擎 InnoDB
show create table my_myisam;
use itheima;

-- 查询当前数据库支持的存储引擎
show engines ;


-- 创建表 my_myisam,并指定引擎MyISAM
create table my_myisam(
    id int,
    name varchar(10)
) engine = MyISAM ;


--
create table my_memory(
    id int,
    name varchar(10)
) engine = Memory ;


--
show variables like 'innodb_file_per_table';






