# python program to print pascal triangle star pattern

def pascal_triangle(num):
    for i in range(1,num+1):
        for j in range(num-i):
            print(" ",end=" ")
        for k in range(i):
            print("*",end=" ")
        print()

try:
    while(True):
        num = int(input("Enter number between 1 to 20: "))

        if(num<0 or num>20):
            print("Enter number between 1 to 20.")
        else:
            pascal_triangle(num)

        choice = input("Do you want to continue program (y/n) : ")

        if (choice == "n"):
            print("Program terminated!")
            break

except ValueError as e:
    print(f"Invalid input : {e}")

except Exception as e:
    print(f"Exception caught : {e}")
