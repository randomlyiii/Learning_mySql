-- 存储过程
-- 创建
use itcast;
create procedure p1()
begin
    select count(*) from student;
end;

-- 调用
call p1();

-- 查看
select * from information_schema.ROUTINES where ROUTINE_SCHEMA = 'itcast';

show create procedure p1;

-- 删除
drop procedure if exists p1;

-- linux
-- delimiter $$
-- use itcast;
-- create procedure p1()
-- begin
--     select count(*) from student;
-- end;$$




-- 变量：系统变量
--
show session variables ;

show session variables like 'auto%';
show global variables like 'auto%';

select @@global.autocommit;
select @@session.autocommit; -- 准确查看

-- 设置
set session autocommit = 1;

insert into course(id,name) values (6,'ES');
-- commit ;

set global autocommit = 0;-- 重启后会重置为默认值

-- linux systemctl restart mysql;


-- 变量：用户变量
-- 赋值
set @myname = 'itcast';
set @myage := 10;
set @mygender := '男', @myhobby := 'java';

select @mycolor := 'red';
select count(*) into @mycount from tb_user;

-- 使用
select @myname, @myage, @mygender, @myhobby;

select @mycolor, @mycount;

select @abc;










-- 变量：局部变量
-- 声明 - declare
-- 赋值 -
create procedure p2()
begin
    declare stu_count int default 0;
    select count(*) into stu_count from student;
    select stu_count;
end;

call p2();




-- 案例
create procedure p3()
begin
    declare score int default 58;
    declare result varchar(10);

    if score >= 85 then
        set result := '优秀';
    elseif score >= 60 then
        set result := '及格';
    else
        set result := '不及格';
    end if;
    select result;
end;

call p3();





-- in/out/inout
create procedure p4(in score int, out result varchar(10))
begin
    if score >= 85 then
        set result := '优秀';
    elseif score >= 60 then
        set result := '及格';
    else
        set result := '不及格';
    end if;
end;

call p4(98, @result);
select @result;





--
create procedure p5(inout score double)
begin
    set score := score * 0.5;
end;

set @score := 78;
call p5(@score);
select @score;








-- case
create procedure p6(in month int)
begin
    declare result varchar(10);

    case
        when month >= 1 and month <= 3 then
            set result := '第一季度';
        when month >= 4 and month <= 6 then
            set result := '第二季度';
        when month >= 7 and month <= 9 then
            set result := '第三季度';
        when month >= 10 and month <= 12 then
            set result := '第四季度';
        else
            set result := '非法参数';
    end case;

    select concat('您输入的月份为:', month,',所属的季度为:',result);
end;

call p6(3);




-- while
create procedure p7(in n int)
begin
    declare total int default 0;
    while n > 0 do
        set total := total + n;
        set n := n - 1;
    end while;
    select total;
end;

call p7(10);





-- repeat
create procedure p8(in n int)
begin
    declare total int default 0;

    repeat
        set total := total + n;
        set n := n - 1;
    until n <= 0
    end repeat;

    select total;
end;

call p8(10);





-- loop
create procedure p9(in n int)
begin
    declare total int default 0;

    sum:loop
        if n <= 0 then
            leave sum;
        end if;

        set total := total + n;
        set n := n - 1;
    end loop sum;

    select total;
end;

call p9(10);





-- loop
create procedure p10(in n int)
begin
    declare total int default 0;

    sum:loop
        if n <= 0 then
            leave sum;
        end if;

        if n%2 = 1 then
            set n := n - 1;
            iterate sum;
        end if;

        set total := total + n;
        set n := n - 1;
    end loop sum;

    select total;
end;

call p10(10);-- 2 4 6 8 10




-- 通过变量记录查询结果
create procedure p12(in uage int)
begin
    declare uname varchar(100);
    declare upro varchar(100);
    declare u_cursor cursor for select name, profession from tb_user where age <= uage;
    declare exit handler for not found close u_cursor;

    drop table if exists tb_user_pro;
    create table if not exists tb_user_pro(
        id int primary key auto_increment,
        name varchar(100),
        profession varchar(100)
    );

    open u_cursor;
    while true do
        fetch u_cursor into uname,upro;
        insert into tb_user_pro values (null, uname, upro);
        end while;
    close u_cursor;
end;

call p12(30);
select * from tb_user_pro;




-- 存储函数
create function fun1(n int)
returns int deterministic
begin
    declare total int default 0;

    while n > 0 do
        set total := total + n;
        set n := n - 1;
        end while;

    return total;
end;

select fun1(100);





-- 触发器
create table user_logs(
  id int(11) not null auto_increment,
  operation varchar(20) not null comment '操作类型, insert/update/delete',
  operate_time datetime not null comment '操作时间',
  operate_id int(11) not null comment '操作的ID',
  operate_params varchar(500) comment '操作参数',
  primary key(`id`)
)engine=innodb default charset=utf8;


--
create trigger tb_user_insert_trigger
    after insert on tb_user for each row
begin
    insert into user_logs(id, operation, operate_time, operate_id, operate_params) values
    (null, 'insert', now(), new.id, concat('插入的数据内容为：id=',new.id,',name=',new.name,',phone=',new.phone,',email=',new.email,',profession=',new.profession));
end;


--
show triggers ;

--
drop trigger tb_user_insert_trigger;

--
insert into tb_user(id, name, phone, email, profession, age, gender, status, createtime)
VALUES (25,'二皇子','18809091212','erhuangzi@163.com','软件工程',23,'1','1',now());




-- 修改数据的触发器
create trigger tb_user_update_trigger
    after update on tb_user for each row
begin
    insert into user_logs(id, operation, operate_time, operate_id, operate_params) values
    (null, 'update', now(), new.id,
     concat('更新之前的数据内容为：id=',old.id,',name=',old.name,',phone=',old.phone,',email=',old.email,',profession=',old.profession,
         ' | 更新之后的数据内容为：id=',new.id,',name=',new.name,',phone=',new.phone,',email=',new.email,',profession=',new.profession));
end;

--
update tb_user set profession = '会计' where id = 23;

update tb_user set profession = '会计' where id <= 5;


-- 删除数据的触发器
create trigger tb_user_delete_trigger
    after delete on tb_user for each row
begin
    insert into user_logs(id, operation, operate_time, operate_id, operate_params) values
    (null, 'delete', now(), old.id,
     concat('删除之后的数据内容为：id=',old.id,',name=',old.name,',phone=',old.phone,',email=',old.email,',profession=',old.profession
         ));
end;

--
delete from tb_user where id = 25;







-- 锁
-- 全局锁
-- 备份的一致性
-- flush tables with read lock ;

-- windows
-- mysqldump -h 192.168.146.204 -uroot -p1234 db01 > D:/db01.sql
-- mysqldump -h 192.168.xxx.xxx -uroot -p"secret" database_name > D:/.../name.sql

unlock tables ;
create database db01;

use db01;
create table student(
    id int auto_increment primary key ,
    name varchar(10)
);



-- innoDB引擎，可以不加锁
-- mysqldump --single-transaction -h 192.168.146.204 -uroot -p1234 db01 > D:/db01.sql






-- 表级锁
use itcast;


-- lock tables score read; -- 表共享读锁
-- select * from score; -- 可读
-- 不能更新

-- lock tables score write; -- 表独占写锁
-- select * from score; -- 可读
-- 本体客户端可更新，其他客户端无法更新
-- unlock tables;





-- 元数据锁
-- 查看
begin ;
select object_type,object_schema,object_name,lock_type,lock_duration from performance_schema.metadata_locks;
commit ;

alter table score add column java int;
alter table score drop column java;







-- 意向锁
begin ;
select * from tb_user where id = 1 lock in share mode ;
select object_schema,object_name,INDEX_NAME,LOCK_TYPE,LOCK_MODE,LOCK_DATA from performance_schema.data_locks;
commit ;

-- 意向共享锁（IS):与表锁共享锁（read）兼容，与表锁排他锁（write）互斥
-- 意向排他锁（IX）：与表锁共享锁（read）和排他锁（write）都互斥。 意向锁之间不会互斥
lock tables tb_user read;





-- 行级锁
show index from tb_user;
begin ;
select * from tb_user where id = 1 lock in share mode ;
select OBJECT_SCHEMA,OBJECT_NAME,INDEX_NAME,LOCK_TYPE,LOCK_MODE,LOCK_DATA from performance_schema.data_locks;
commit;

-- InnoDB的行锁是针对于索引的，不通过索引条件检索数据时，会升级为表锁




-- 间隙锁/临键锁
-- lock_mode: X 排他 GAP 间隙 S 共享
begin;
-- update...
select OBJECT_SCHEMA,OBJECT_NAME,INDEX_NAME,LOCK_TYPE,LOCK_MODE,LOCK_DATA from performance_schema.data_locks;










show variables like '%hash_index%';

show variables like '%log_buffer_size%';

show variables like '%flush_log%';

show variables like '%data_file_path%';

show variables like '%file_per_table%';

-- 通用表空间
use itcast;
create tablespace ts_itheima add datafile 'myitheima.ibd' engine = innodb;
create table a(id int primary key auto_increment, name varchar(10)) engine = innodb tablespace ts_itheima;



show engine innodb status ;




-- MVCC
-- 当前读
-- 如select...lock in share mode

-- 快照读
-- 如简单的select(不加锁)
-- Serializable:快照读会退化为当前读

--


-- 本地cmd执行mysqladmin --help可以获得各种参数介绍



