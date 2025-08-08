/*
연습문제 실습
*/
use studydb;
-- 실습 2-8
CREATE TABLE TblUser (
	user_id varchar(10) primary key,
	user_name varchar(10) not null,
	user_hp char(13),
	user_age int,
	user_addr varchar(100)
);


CREATE TABLE TblProduct(
	prod_no int primary key,
    prod_name varchar(20),
    prod_price int,
    prod_stock int, 
    prod_company varchar(20),
    prod_date date
);

insert into tbluser values ('p101', '김유신', '010-1234-1001', 25, '경남 김해시');
insert into tbluser  values ('p102', '김춘추', '010-1234-1002', 23, '경남 경주시');
insert into tbluser  values ('p103', '장보고', NULL , 31, '전남 완도군');
insert into tbluser values ('p104', '강감찬', NULL , NULL, '서울시 중구');
insert into tbluser  values ('p105', '이순신', '010-1234-1005', 50, NULL);

insert into tblProduct values (1001, '냉장고', 800000, 25, 'LG전자', '2022-01-06');
insert into tblProduct values (1002, '노트북', 1200000, 120, '삼성전자', '2022-01-07');
insert into tblProduct values (1003, '모니터', 350000, 35, 'LG전자', '2023-01-13');
insert into tblProduct values (1004, '세탁기', 1000000, 80, '삼성전자', '2021-01-01');
insert into tblProduct values (1005, '컴퓨터', 1500000, 20, '삼성전자', '2023-10-01');
insert into tblProduct values (1006, '휴대폰', 950000, 102, null, null);

-- 실습 2-9
select * FROM TBLUSER;
SELECT USER_NAME FROM TBLUSER;
SELECT USER_NAME, USER_HP FROM TBLUSER;
SELECT * FROM TBLUSER WHERE USER_ID = 'P102';
select * FROM TBLUSER WHERE USER_ID = 'P104' OR USER_ID = 'P105';
select * FROM TBLUSER WHERE USER_ADDR = '부산시 금정구';
select * FROM TBLUSER WHERE USER_AGE > 30;
SELECT * FROM TBLUSER WHERE USER_HP IS NULL;
UPDATE TBLUSER SET USER_AGE = 42 WHERE USER_ID='P104';
UPDATE TBLUSER SET USER_ADDR = '부산시 진구' WHERE USER_ID='P105';
DELETE FROM TBLUSER WHERE USER_ID='P103';

SELECT * FROM TBLPRODUCT;
SELECT PROD_NAME FROM TBLPRODUCT;
SELECT PROD_NAME, PROD_COMPANY, PROD_PRICE FROM TBLPRODUCT;
SELECT * FROM TBLPRODUCT WHERE PROD_COMPANY = 'LG전자';
SELECT * FROM TBLPRODUCT WHERE PROD_COMPANY= '삼성전자';
UPDATE TBLPRODUCT SET 
	PROD_COMPANY='삼성전자',
    PROD_DATE='2024-01-01'
    WHERE
    PROD_NO=1006;
    
