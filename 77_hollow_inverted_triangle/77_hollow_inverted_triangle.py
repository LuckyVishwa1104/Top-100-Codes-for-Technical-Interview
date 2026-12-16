# python program to print hollow inverted right angle trianlge star pattern 

def hollowInveredTriangle(num):
    for i in range(num,0,-1):
        for j in range(i,0,-1):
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
            hollowInveredTriangle(num)

        choice = input("Do you want to continue program (y/n) : ")

        if (choice == "n"):
            print("Program terminated!")
            break

except ValueError as e:
    print(f"Invalid input : {e}")

except Exception as e:
    print(f"Exception caught : {e}")


