# Lists
cities = ["Hyderabad", "Bangalore", "Mumbai", "Delhi", "Chennai"]

print(cities[0])     # Hyderabad — first item
print(cities[-1])    # Chennai — last item
print(len(cities))   # 5

cities.append("Pune")        # add to end
cities.remove("Mumbai")      # remove by value
print(sorted(cities))        # alphabetical sort

# Slicing
print(cities[0:3])   # first 3 items
print(cities[1:4])   # index 1 to 3

# Dictionaries
employee = {
    "name": "Vamsi",
    "salary": 85000,
    "city": "Hyderabad",
    "department": "Engineering"
}

print(employee["name"])        # Vamsi
print(employee["salary"])      # 85000

employee["salary"] = 90000     # update
employee["experience"] = 2     # add new key

print(employee.keys())         # all keys
print(employee.values())       # all values
print(employee.items())        # all key-value pairs

# List of dictionaries — like a SQL table
employees = [
    {"name": "Vamsi",  "salary": 85000, "dept": "Data"},
    {"name": "Rahul",  "salary": 72000, "dept": "Engineering"},
    {"name": "Priya",  "salary": 92000, "dept": "Data"},
    {"name": "Amit",   "salary": 68000, "dept": "Support"}
]

# Access one row
print(employees[0])             # first employee dict
print(employees[0]["name"])     # Vamsi

# Loop through all employees
for emp in employees:
    print(emp["name"], emp["salary"])
