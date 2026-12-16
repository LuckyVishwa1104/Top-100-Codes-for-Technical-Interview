# Python program to print a hollow right angled triangle star pattern

def right_angle_triangle(num):
    for i in range(1, num+1):
        for j in range(1, i+1):
            if (j==1 or i==j or i==num):
                print("*", end=" ")
            else:
                print(" ", end=" ")
        print()

try:
    while(True):
        num = int(input("Enter number between 1 to 20: "))

        if(num<0 or num>20):
            print("Enter number between 1 to 20.")
        else:
            right_angle_triangle(num)

        choice = input("Do you want to continue program (y/n) : ")

        if (choice == "n"):
            print("Program terminated!")
            break

except ValueError as e:
    print(f"Invalid input : {e}")

except Exception as e:
    print(f"Exception caught : {e}")
