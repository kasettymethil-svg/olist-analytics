# Variables and Data Types
name = "Vamsi"
age = 25
salary = 85000.50
is_employed = True
nothing = None

# Check types
print(type(name))        # <class 'str'>
print(type(age))         # <class 'int'>
print(type(salary))      # <class 'float'>
print(type(is_employed)) # <class 'bool'>

# Math operators
print(10 + 5)    # 15
print(10 - 5)    # 5
print(10 * 5)    # 50
print(10 / 3)    # 3.333
print(10 // 3)   # 3   — floor division
print(10 % 3)    # 1   — remainder
print(10 ** 2)   # 100 — power

# String operations
print(name.upper())           # VAMSI
print(name.lower())           # vamsi
print(len(name))              # 5
print(name[0])                # V
print(name[0:3])              # Vam

# f-string
print(f"My name is {name} and my salary is {salary}")
