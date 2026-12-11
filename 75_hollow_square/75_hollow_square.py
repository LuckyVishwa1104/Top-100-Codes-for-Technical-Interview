# python program to print hollow square star pattern 

def hollow_square(num):
    for i in range(num):
        for j in range(num):
            if (i in [0,num-1] or j in [0,num-1]):
                print("*", end=" ")
            else:
                print(" ",end=" ")
        print()

try:
    while(True):
        num = int(input("Enter number between 1 to 20: "))

        if(num<0 or num>20):
            print("Enter number between 1 to 20.")
        else:
            hollow_square(num)

        choice = input("Do you want to continue program (y/n) : ")

        if (choice == "n"):
            print("Program terminated!")
            break

except ValueError as e:
    print(f"Invalid input : {e}")

except Exception as e:
    print(f"Exception caught : {e}")
    
