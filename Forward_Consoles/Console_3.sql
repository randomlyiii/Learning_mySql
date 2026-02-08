-- 视图

create table student(
    id int,
    name varchar(50),
    no varchar(50)
) comment '';
insert into student(id, name, no) VALUES (1,'黛绮丝','2000100100'),
                                         (2,'谢逊','2000100102'),
                                         (3,'殷天正','2000100103'),
                                         (4,'韦一笑','2000100104');
use itcast;
drop table student;

-- 创建视图
create or replace view stu_v_1 as select id,name from student where id <= 10;

-- 查询
show create view stu_v_1;

select * from stu_v_1;

select * from stu_v_1 where id < 3;

-- 修改
create or replace view stu_v_1 as select id,name,no from student where id <= 10;

alter view stu_v_1 as select id,name from student where id <= 10;

-- 删除
drop view if exists stu_v_0;


-- ----------------------------------------
create or replace view stu_v_1 as select id,name from student where id <= 20 with cascaded check option ;

select * from stu_v_1;

insert into stu_v_1 values(6,'Tom');

insert into stu_v_1 values(30,'Tom');

-- cascaded
create or replace view stu_v_1 as select id,name from student where id <= 20;

insert into stu_v_1 values (5, 'Tom');

insert into stu_v_1 values (25,'Tom');

create or replace view stu_v_2 as select id,name from stu_v_1 where id >= 10 with cascaded check option ;

insert into stu_v_2 values (7, 'Tom');

insert into stu_v_2 values (26, 'Tom');

insert into stu_v_2 values (15, 'Tom');

create or replace view stu_v_3 as select id,name from stu_v_2 where id <= 15;

insert into stu_v_3 values (11, 'Tom');

insert into stu_v_3 values (17, 'Tom');

insert into stu_v_3 values (28, 'Tom'); -- v1检查失败


-- local
-- 递归检查，依赖视图没定义则不检查
create or replace view stu_v_4 as select id,name from student where id <= 15;

insert into stu_v_4 values (5, 'Tom');

insert into stu_v_4 values (16,'Tom');

create or replace view stu_v_5 as select id,name from stu_v_4 where id >= 10 with local check option ;

insert into stu_v_5 values (13, 'Tom');

insert into stu_v_5 values (17, 'Tom');

create or replace view stu_v_6 as select id,name from stu_v_5 where id < 20;

insert into stu_v_6 values (14, 'Tom');



-- 创建视图，使用聚合函数
create view stu_v_count as select count(*) from student;

insert into stu_v_count values (10);








use itcast;


-- 案例
-- 1.为了保证安全性，开发者在操作tb_user表的时候，只能看到用户的基本字段，屏蔽手机号和邮箱两个字段
create or replace view tb_user_view as select id,name,profession,age,gender,status,createtime from tb_user;

select * from tb_user_view;

-- 2.查询每个学生所选修的课程（三张表联查） 简化操作

select s.name, s.no, c.name from student s, student_course sc, course c where s.id = sc.studentid and sc.courseid = c.id;

create view tb_stu_course_view as select s.name student_name, s.no student_no, c.name course_name from student s, student_course sc, course c where s.id = sc.studentid and sc.courseid = c.id;

select * from tb_stu_course_view;







