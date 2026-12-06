# python program to print a pyramid star pattern in reverse form

def pyramid_pattern(num):
    for i in range(num, 0, -1):
        for k in range(num-i):
            print(" ", end=" ")
        for j in range (2*i - 1):
            print("*", end=" ")
        print()

try:
    while(True):
        num = int(input("Enter number between 1 to 20: "))

        if (num<=0 or num>20):
            print("Enter number between 1 to 20.")
        else:
            pyramid_pattern(num)

        choice = input("Do you want to continue program (y/n) :")
        if (choice == "n"):
            print("Program finished!")
            break

except ValueError as e:
    print(f"Enter a valid inpt: {e}")

except Exception as e:
    print(f"Exception caught: {e}")
