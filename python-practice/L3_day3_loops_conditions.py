# If / elif / else
salary = 85000

if salary > 90000:
    print("High")
elif salary > 70000:
    print("Medium")
else:
    print("Low")

# For loop — through list
cities = ["Hyderabad", "Bangalore", "Mumbai", "Delhi"]

for city in cities:
    print(city)

# For loop — with range
for i in range(5):
    print(i)           # 0 1 2 3 4

# For loop — with enumerate (index + value)
for i, city in enumerate(cities):
    print(i, city)     # 0 Hyderabad, 1 Bangalore ...

# While loop
count = 0
while count < 3:
    print(f"Count is {count}")
    count += 1

# Loop through dictionary
employee = {"name": "Vamsi", "salary": 85000, "city": "Hyderabad"}
for key, value in employee.items():
    print(f"{key} = {value}")

# List comprehension — basic
numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

doubled    = [n * 2 for n in numbers]
evens      = [n for n in numbers if n % 2 == 0]
big_cities = [c for c in cities if len(c) > 6]

print(doubled)     # [2, 4, 6, 8, 10, 12, 14, 16, 18, 20]
print(evens)       # [2, 4, 6, 8, 10]
print(big_cities)  # ['Hyderabad', 'Bangalore']

# Nested condition inside loop
for n in numbers:
    if n % 2 == 0:
        print(f"{n} is even")
    else:
        print(f"{n} is odd")
