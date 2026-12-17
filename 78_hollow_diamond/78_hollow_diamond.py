# python program to print hollow pyramid star pattern 

def hollow_pyramid(num):
    for i in range(1, num+1):
        for j in range(1,(num - i)+1):
            print(" ", end=" ")
        for k in range(1, (2*i - 1)+1):
            if (k==1 or k==(2 * i - 1) or i==num):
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
            hollow_pyramid(num)

        choice = input("Do you want to continue program (y/n) : ")

        if (choice == "n"):
            print("Program terminated!")
            break

except ValueError as e:
    print(f"Invalid input : {e}")

except Exception as e:
    print(f"Exception caught : {e}")
