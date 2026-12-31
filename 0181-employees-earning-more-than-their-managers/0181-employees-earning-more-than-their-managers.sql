SELECT
    e.name AS Employee
FROM Employee e
JOIN Employee ee
ON ee.id = e.managerId AND e.salary > ee.salary
WHERE e.managerId IS NOT NULL