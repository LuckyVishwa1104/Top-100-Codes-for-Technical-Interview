# python program to print right angle triangle star patter in inverted

def inverted_right_angle(num):
    for i in range(num, 0, -1):
        for j in range(i):
            print("*", end=" ")
        print()


try:
    while(True):
        num = int(input("Enter number between 1 to 20:"))

        if (num<=0 or num>20):
            print("Enter number between 1 to 20.")
        else:
            inverted_right_angle(num)

        choice = input("Do you want to continue program (y/n) :")
        if (choice == "n"):
            print("Program finished!")
            break

except ValueError as e:
    print(f"Enter a valid inpt: {e}")

except Exception as e:
    print(f"Exception caught: {e}")

