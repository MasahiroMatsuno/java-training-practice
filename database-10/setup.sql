-- ==========================================
-- 1. CREATE TABLE（既存テーブル削除 → 新規作成）
-- ==========================================
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
  dept_id   INT PRIMARY KEY,
  dept_name VARCHAR(50) NOT NULL
);

CREATE TABLE employees (
  emp_id   INT PRIMARY KEY,
  emp_name VARCHAR(50) NOT NULL,
  age      INT,
  dept_id  INT,
  FOREIGN KEY (dept_id) REFERENCES departments (dept_id)
);

-- ==========================================
-- 2. INSERT（部署 3 件、社員 5 件を登録）
-- ==========================================
INSERT INTO departments (dept_id, dept_name) VALUES
  (10, '営業部'),
  (20, '経理部'),
  (30, '企画部');

INSERT INTO employees (emp_id, emp_name, age, dept_id) VALUES
  (1, '田中太郎', 24, 10),
  (2, '佐藤花子', 32, 10),
  (3, '鈴木一郎', 29, 20),
  (4, '高橋美咲', 41, 20),
  (5, '伊藤健太', 22, 10);

-- ==========================================
-- 3. SELECT（データの取得と件数確認）
-- ==========================================
-- ① 全社員の一覧
SELECT * FROM employees;
-- 結果: 5 件

-- ② 年齢で絞り込んだ一覧（30 歳以上の社員）
SELECT emp_id, emp_name, age
FROM employees
WHERE age >= 30;
-- 結果: 2 件

-- ③ 部署 ID で絞り込んだ一覧（営業部: dept_id = 10）
SELECT emp_id, emp_name, age
FROM employees
WHERE dept_id = 10;
-- 結果: 3 件

-- ④ JOIN で部署名も一緒に表示
SELECT e.emp_id, e.emp_name, e.age, d.dept_name
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
ORDER BY e.emp_id;
-- 結果: 5 件

-- ==========================================
-- 4. UPDATE（社員 1 人の部署と年齢を変更）
-- ==========================================
-- 田中太郎（emp_id = 1）の年齢を 25 歳、部署を経理部（20）へ変更
UPDATE employees
SET age = 25, dept_id = 20
WHERE emp_id = 1;

SELECT * FROM employees WHERE emp_id = 1;
-- 結果: 1 件

-- ==========================================
-- 5. DELETE（社員の削除と、「社員がいない部署」と「社員がいる部署」をそれぞれ削除し、結果の違いを確認）
-- ==========================================
-- 伊藤健太（emp_id = 5）を削除
DELETE FROM employees
WHERE emp_id = 5;

-- 社員がいない部署（企画部: dept_id = 30）を削除
DELETE FROM departments
WHERE dept_id = 30;
-- 結果: 所属している社員が0人のため、削除に成功する

-- 社員がいる部署（営業部: dept_id = 10）を削除
DELETE FROM departments
WHERE dept_id = 10;
-- 結果: 営業部には佐藤花子が残っているため、外部キー制約によって削除できない



