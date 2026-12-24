# python program to print a plus star pattern

def plus_pattern(num):
    for i in range (num):
        a = num//2
        for j in range(num):
            if(j == a or i==a):
                print("*",end=" ")
            else:
                print(" ",end=" ")
        print()

try:
    while(True):
        num = int(input("Enter number between 1 to 20: "))

        if(num<0 or num>20 or num%2==0):
            print("Enter an odd number between 1 to 20.")
        else:
            plus_pattern(num)

        choice = input("Do you want to continue program (y/n) : ")

        if (choice == "n"):
            print("Program terminated!")
            break

except ValueError as e:
    print(f"Invalid input : {e}")

except Exception as e:
    print(f"Exception caught : {e}")
