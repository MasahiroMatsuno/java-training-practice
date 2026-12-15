-- ==========================================
-- 使用するテーブルと初期データ
-- ==========================================
-- 既存のテーブルを削除（子 → 親の順）
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- 部署
CREATE TABLE departments (
  dept_id   INT PRIMARY KEY,
  dept_name VARCHAR(50) NOT NULL
);

-- 社員
CREATE TABLE employees (
  emp_id   INT PRIMARY KEY,
  emp_name VARCHAR(50) NOT NULL,
  age      INT,
  dept_id  INT,
  FOREIGN KEY (dept_id) REFERENCES departments (dept_id)
);

-- 給与（社員 1 人につき 1 件）
CREATE TABLE salaries (
  emp_id INT PRIMARY KEY,
  salary INT NOT NULL,
  FOREIGN KEY (emp_id) REFERENCES employees (emp_id)
);

INSERT INTO departments (dept_id, dept_name) VALUES
  (100, '人事部'),
  (200, '開発部'),
  (300, '営業部'),
  (400, '総務部');   -- 社員が 1 人もいない部署

INSERT INTO employees (emp_id, emp_name, age, dept_id) VALUES
  (1, 'Alice',   25, 100),
  (2, 'Bob',     31, 200),
  (3, 'Charlie', 28, 200),
  (4, 'Dave',    45, 300),
  (5, 'Eve',     38, 300),
  (6, 'Frank',   22, 200);

-- Eve は給与が未登録（LEFT JOIN の確認用）
INSERT INTO salaries (emp_id, salary) VALUES
  (1, 300000),
  (2, 420000),
  (3, 350000),
  (4, 500000),
  (6, 280000);

-- ==========================================
-- 1. 集計（GROUP BY + HAVING）
-- ==========================================

-- (1) 平均年齢が 30 以上の部署の、部署 ID と平均年齢を取得する
-- 結果: 1 件（300: 41.5）
SELECT dept_id, AVG(age) AS avg_age
FROM employees
GROUP BY dept_id
HAVING AVG(age) >= 30
ORDER BY dept_id;

-- (2) 部署ごとの合計給与と平均給与の両方を、1 つの SELECT で取得する（部署名も表示する）
-- 結果: 3 件
SELECT d.dept_id,
       d.dept_name,
       SUM(s.salary) AS total_salary,
       AVG(s.salary) AS avg_salary
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
JOIN salaries s    ON e.emp_id  = s.emp_id
GROUP BY d.dept_id, d.dept_name
ORDER BY d.dept_id;

-- ==========================================
-- 2. 結合（JOIN）
-- ==========================================

-- (3) LEFT JOIN を使って、給与が未登録の社員だけを取得する
-- 結果: 1 件（Eve）
SELECT e.emp_id, e.emp_name
FROM employees e
LEFT JOIN salaries s ON e.emp_id = s.emp_id
WHERE s.emp_id IS NULL;

-- (4) 社員が 1 人もいない部署 だけを取得する（LEFT JOINを使用）
-- 結果: 1 件（総務部）
SELECT d.dept_id, d.dept_name
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id
WHERE e.emp_id IS NULL;

-- ==========================================
-- 3. 副問合せ
-- ==========================================

-- (5) 全社員の平均給与を上回る社員の、社員名と給与を取得する
-- 結果: 2 件（Bob: 420000, Dave: 500000 ※全体の平均給与は 370000）
SELECT e.emp_name, s.salary
FROM employees e
JOIN salaries s ON e.emp_id = s.emp_id
WHERE s.salary > (
  SELECT AVG(salary) FROM salaries
)
ORDER BY e.emp_id;

-- (6) 「開発部」の社員の給与を 5% 上げる UPDATE（部署名からサブクエリで dept_id を調べる）
-- 結果: 3 件更新（Bob: 441000, Charlie: 367500, Frank: 294000）
UPDATE salaries
SET salary = salary * 1.05
WHERE emp_id IN (
  SELECT emp_id
  FROM employees
  WHERE dept_id = (
    SELECT dept_id
    FROM departments
    WHERE dept_name = '開発部'
  )
);

-- （確認用）(6) の更新後の開発部社員の給与を確認する
-- 結果: 3 件
SELECT e.emp_id, e.emp_name, d.dept_name, s.salary
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
JOIN salaries s    ON e.emp_id  = s.emp_id
WHERE d.dept_name = '開発部'
ORDER BY e.emp_id;