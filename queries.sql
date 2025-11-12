-- View all students and their marks
SELECT s.Name, sub.SubjectName, m.Marks
FROM Students s
JOIN Marks m ON s.StudentID = m.StudentID
JOIN Subjects sub ON m.SubjectID = sub.SubjectID;

-- Find top student in CSE department
SELECT s.Name, AVG(m.Marks) AS AvgMarks
FROM Students s
JOIN Marks m ON s.StudentID = m.StudentID
WHERE s.Department = 'CSE'
GROUP BY s.Name
ORDER BY AvgMarks DESC
LIMIT 1;

-- Show students who scored above 80 in any subject
SELECT DISTINCT s.Name, m.Marks
FROM Students s
JOIN Marks m ON s.StudentID = m.StudentID
WHERE m.Marks > 80;

-- Count students in each department
SELECT Department, COUNT(*) AS StudentCount
FROM Students
GROUP BY Department;
