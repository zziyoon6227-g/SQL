-- 기존 테이블/시퀀스 삭제
DROP TABLE reply CASCADE CONSTRAINTS;
DROP TABLE boardss CASCADE CONSTRAINTS;
DROP SEQUENCE reply_seq;
DROP SEQUENCE boardss_seq;


-- 게시판 테이블 생성
CREATE TABLE boardss (
    bno NUMBER PRIMARY KEY,
    btitle VARCHAR2(100) NOT NULL,
    bcontent VARCHAR2(1000) NOT NULL,
    bwriter VARCHAR2(50) NOT NULL,
    view_count NUMBER DEFAULT 0,
    created_at DATE DEFAULT SYSDATE,
    updated_at DATE DEFAULT SYSDATE
);

-- 게시판 시퀀스 생성
CREATE SEQUENCE boardss_seq
START WITH 1
INCREMENT BY 1
NOCACHE
NOCYCLE;

-- 댓글 테이블 생성
CREATE TABLE reply (
    rno NUMBER PRIMARY KEY,
    bno NUMBER NOT NULL,
    content VARCHAR2(500) NOT NULL,
    writer VARCHAR2(50) NOT NULL,
    rdate DATE DEFAULT SYSDATE
);

-- 댓글 시퀀스 생성
CREATE SEQUENCE reply_seq
START WITH 1
INCREMENT BY 1
NOCACHE
NOCYCLE;

-- 댓글 외래키 설정
ALTER TABLE reply
ADD CONSTRAINT fk_reply_board
FOREIGN KEY (bno)
REFERENCES boardss(bno)
ON DELETE CASCADE;

-- 테스트 데이터 입력
INSERT INTO boardss (bno, btitle, bcontent, bwriter)
VALUES (boardss_seq.NEXTVAL, '첫 번째 글', '내용1', '홍길동');

INSERT INTO boardss (bno, btitle, bcontent, bwriter)
VALUES (boardss_seq.NEXTVAL, '두 번째 글', '내용2', '이순신');

INSERT INTO boardss (bno, btitle, bcontent, bwriter)
VALUES (boardss_seq.NEXTVAL, '세 번째 글', '내용3', '김유신');

INSERT INTO boardss (bno, btitle, bcontent, bwriter)
VALUES (boardss_seq.NEXTVAL, '4 번째 글', '내용4', '곽지윤');

INSERT INTO boardss (bno, btitle, bcontent, bwriter)
VALUES (boardss_seq.NEXTVAL, '5 번째 글', '내용5', '김수진');

INSERT INTO boardss (bno, btitle, bcontent, bwriter)
VALUES (boardss_seq.NEXTVAL, '6 번째 글', '내용6', '김나라');

INSERT INTO boardss (bno, btitle, bcontent, bwriter)
VALUES (boardss_seq.NEXTVAL, '7 번째 글', '내용7', '배나라');

INSERT INTO boardss (bno, btitle, bcontent, bwriter)
VALUES (boardss_seq.NEXTVAL, '8 번째 글', '내용8', '김유진');

INSERT INTO boardss (bno, btitle, bcontent, bwriter)
VALUES (boardss_seq.NEXTVAL, '9 번째 글', '내용9', '이수정');

INSERT INTO boardss (bno, btitle, bcontent, bwriter)
VALUES (boardss_seq.NEXTVAL, '10 번째 글', '내용10', '임윤정');

INSERT INTO boardss (bno, btitle, bcontent, bwriter)
VALUES (boardss_seq.NEXTVAL, '11 번째 글', '내용11', '김동민');

-- 댓글 테스트 데이터
INSERT INTO reply (rno, bno, content, writer)
VALUES (reply_seq.NEXTVAL, 1, '첫 번째 글 댓글입니다.', '댓글작성자1');

INSERT INTO reply (rno, bno, content, writer)
VALUES (reply_seq.NEXTVAL, 1, '두 번째 댓글입니다.', '댓글작성자2');

INSERT INTO reply (rno, bno, content, writer)
VALUES (reply_seq.NEXTVAL, 2, '두 번째 글의 댓글입니다.', '댓글작성자3');

COMMIT;

-- 게시글 확인
SELECT
    bno,
    btitle,
    bwriter,
    view_count,
    TO_CHAR(created_at, 'YYYY-MM-DD') AS created_at,
    TO_CHAR(updated_at, 'YYYY-MM-DD') AS updated_at
FROM boardss
ORDER BY bno DESC;

-- 댓글 확인
SELECT * FROM reply ORDER BY rno DESC;

-- 시퀀스 확인
SELECT * FROM user_sequences;



SELECT bno, btitle, bwriter
FROM boardss
WHERE bwriter LIKE '%곽지윤%';
