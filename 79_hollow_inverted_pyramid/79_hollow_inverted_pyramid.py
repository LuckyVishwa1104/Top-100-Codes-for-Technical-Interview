# python program to print hollow inverted pyramid star pattern

def hollow_pyramid_inverted(num):
    for i in range (num,0,-1):
        for k in range(num-i):
            print(" ", end=" ")
        for j in range(2*i-1,0,-1):
            if (i==num or j==(2*i - 1) or j==1):
                print("*",end=" ")
            else:
                print(" ",end=" ")
        print()

try:
    while(True):
        num = int(input("Enter number between 1 to 20: "))

        if(num<0 or num>20):
            print("Enter number between 1 to 20.")
        else:
            hollow_pyramid_inverted(num)

        choice = input("Do you want to continue program (y/n) : ")

        if (choice == "n"):
            print("Program terminated!")
            break

except ValueError as e:
    print(f"Invalid input : {e}")

except Exception as e:
    print(f"Exception caught : {e}")
