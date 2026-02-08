--
create user 'itcast'@'localhost' identified by '123456';

--
create user 'heima'@'%' identified by '123456';


--
alter user 'heima'@'%' identified with mysql_native_password by '1234';


--
drop user 'itcast'@'localhost';




-- 查询权限
show grants for 'heima'@'%';


-- 授权
grant all on itcast.* to 'heima'@'%';


-- 撤销权限
revoke all on itcast.* from 'heima'@'%';




