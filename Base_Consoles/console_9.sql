-- ---------------------------- 事务操作 ----------------------------
-- 数据准备
create table account(
    id int auto_increment primary key comment '主键ID',
    name varchar(10) comment '姓名',
    money int comment '余额'
) comment '账户表';
insert into account(id, name, money) VALUES (null,'张三',2000),(null,'李四',2000);
use itheima;

-- 恢复数据
update account set money = 2000 where name = '张三' or name = '李四';


select @@autocommit;

set @@autocommit = 0; -- 设置为手动提交

-- 转账
-- 1.
select * from account where name = '张三';

-- 2.
update account set money = money - 1000 where name = '张三';

-- 3.
update account set money = money + 1000 where name = '李四';




-- 提交事务
commit ;

-- 回滚事务
rollback ;



-- 方式二
-- 转账
start transaction ;

-- 1.
select * from account where name = '张三';

-- 2.
update account set money = money - 1000 where name = '张三';

-- 程序报错...

-- 3.
update account set money = money + 1000 where name = '李四';


-- 提交事务
commit ;

-- 回滚事务
rollback ;


















-- 查看事务隔离级别
select @@transaction_isolation;

-- 设置
set session transaction isolation level read uncommitted ;
-- 默认
set session transaction isolation level repeatable read ;





















