# Basic function — no return
def greet(name):
    print(f"Hello {name}!")

greet("Vamsi")
greet("Rahul")

# Function with return
def calculate_bonus(salary):
    return salary * 0.1

bonus = calculate_bonus(85000)
print(f"Bonus: {bonus}")       # 8500.0

# Function with multiple parameters
def full_name(first, last):
    return f"{first} {last}"

print(full_name("Vamsi", "Kasetty"))

# Function with default parameter
def calculate_bonus_rate(salary, rate=0.1):
    return salary * rate

print(calculate_bonus_rate(85000))        # uses default 0.1
print(calculate_bonus_rate(85000, 0.2))   # overrides to 0.2

# Passing a LIST as parameter
def show_all_salaries(salary_list):
    for salary in salary_list:
        print(f"Salary: {salary}")

salaries = [50000, 75000, 85000, 92000]
show_all_salaries(salaries)

# Function that processes list and returns new list
def add_bonus_to_all(salary_list, rate=0.1):
    return [s + (s * rate) for s in salary_list]

new_salaries = add_bonus_to_all(salaries)
print(new_salaries)

# Function that filters list
def high_earners(salary_list, threshold=80000):
    return [s for s in salary_list if s > threshold]

print(high_earners(salaries))         # [85000, 92000]
print(high_earners(salaries, 70000))  # [75000, 85000, 92000]

# Lambda function
square = lambda x: x ** 2
print(square(5))    # 25
print(square(12))   # 144

# Lambda inside sorted
employees = [
    {"name": "Vamsi", "salary": 85000},
    {"name": "Rahul", "salary": 72000},
    {"name": "Priya", "salary": 92000}
]

sorted_employees = sorted(employees, key=lambda e: e["salary"], reverse=True)
for emp in sorted_employees:
    print(emp["name"], emp["salary"])
