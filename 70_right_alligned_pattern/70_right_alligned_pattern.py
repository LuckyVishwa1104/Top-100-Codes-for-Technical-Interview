# python program to print star pattern in right alligned formation

def right_allign_pattern(num):
    for i in range(1, num+1):
        for j in range(num):
            if (j < (num-i)):
                print(" ",end=" ")
            else:
                print("*", end=" ")
        print()

try:
    while(True):
        num = int(input("Enter number between 1 to 20:"))

        if (num<=0 or num>20):
            print("Enter number between 1 to 20.")
        else:
            right_allign_pattern(num)

        choice = input("Do you want to continue program (y/n) :")
        if (choice == "n"):
            print("Program finished!")
            break

except ValueError as e:
    print(f"Enter a valid inpt: {e}")

except Exception as e:
    print(f"Exception caught: {e}")


