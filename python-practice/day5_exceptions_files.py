# ============================================
# EXCEPTION HANDLING
# ============================================

# Basic try/except
try:
    result = 10 / 0
except ZeroDivisionError:
    print("Cannot divide by zero")

# Catching any error
try:
    number = int("abc")       # converting text to int — will fail
except ValueError:
    print("That is not a number")

# Multiple except blocks
try:
    numbers = [1, 2, 3]
    print(numbers[10])        # index that doesn't exist
except IndexError:
    print("Index does not exist in list")
except Exception as e:
    print(f"Something else went wrong: {e}")

# Finally — always runs
try:
    result = 10 / 2
except ZeroDivisionError:
    print("Error")
finally:
    print("This always runs regardless")

# Real AE scenario — handling bad data
data = ["100", "200", "abc", "400", "xyz"]

clean_numbers = []
for item in data:
    try:
        clean_numbers.append(int(item))
    except ValueError:
        print(f"Skipping bad value: {item}")

print(clean_numbers)   # [100, 200, 400]


# ============================================
# FILE HANDLING
# ============================================

# Writing to a file
with open("sample.txt", "w") as file:
    file.write("Vamsi\n")
    file.write("Analytics Engineer\n")
    file.write("Hyderabad\n")

# Reading entire file
with open("sample.txt", "r") as file:
    content = file.read()
    print(content)

# Reading line by line
with open("sample.txt", "r") as file:
    for line in file:
        print(line.strip())    # strip() removes \n at end of each line

# Handling file not found
try:
    with open("doesnotexist.txt", "r") as file:
        content = file.read()
except FileNotFoundError:
    print("File not found — check the path")

# Appending to existing file
with open("sample.txt", "a") as file:
    file.write("Python Developer\n")

# Read again to confirm append worked
with open("sample.txt", "r") as file:
    print(file.read())
