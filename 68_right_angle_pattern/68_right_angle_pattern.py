# square start pattern

def square_patter(n):
    for i in range(n):
        for j in range(n):
            print("*", end=" ")
        print()
            
try:

    while (True):
        n = int(input("Enter the number : "))

        if not (1 <= n <= 20):
            print("Enter the number in range 1 to 20")

        else:
            square_patter(n)

        choice = input("Do you want to continue program (y/n) :")
        if (choice == "n"):
            print("Program finished!")
            break

except Exception as e:
    print("Something went wrong :", e)

# python program to print right angled start parttern

def right_angle_pattern(n):
    for i in range (1, n+1):
        for j in range (i):
            print("*", end=' ')
        print()

try:

    while (True):
        n = int(input("Enter the number : "))

        if (n<=0 or n>20):
            print("Enter value between 1 to 20")
        else:
            right_angle_pattern(n)

        choice = input("Do you want to continue program (y/n) :")
        if (choice == "n"):
            print("Program finished!")
            break

except ValueError as e:
    print(f"Invalid input: {e}")

except Exception as e:
    print(f"Something went wrong : {e}")    
