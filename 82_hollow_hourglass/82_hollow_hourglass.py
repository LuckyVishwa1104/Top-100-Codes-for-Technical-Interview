# python program to rpint a hollow hour glass star pattern

def hollow_hourglass(num):
    for i in range(num * 2, 1, -1):
        if i > num:
            rng = i - num
        else:
            rng = num - i + 2

        for j in range(num - rng):
            print(" ", end=" ")

        for k in range(2 * rng - 1):
            if k == 0 or k == (2 * rng - 2) or rng == num or rng == 1:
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
            hollow_hourglass(num)

        choice = input("Do you want to continue program (y/n) : ")

        if (choice == "n"):
            print("Program terminated!")
            break

except ValueError as e:
    print(f"Invalid input : {e}")

except Exception as e:
    print(f"Exception caught : {e}")
