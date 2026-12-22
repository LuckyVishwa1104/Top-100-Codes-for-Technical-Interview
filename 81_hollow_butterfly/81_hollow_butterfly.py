# python program to print hollow butterfly star pattern

def star(num):
    for i in range (1,num+1):
        if(i==1 or i==num ):
            print("*",end=" ")
        else:
            print(" ", end=" ")

def hollow_butterfly(num):
    rng = 0
    for i in range (1, num*2):
        if (i<=num):
            rng=i
        else:
            rng=2*num-i
        star(rng)
        for j in range(2*(num - rng)):
            print(" ",end=" ")
        star(rng)
        print()
    pass

try:
    while(True):
        num = int(input("Enter number between 1 to 20: "))

        if(num<0 or num>20):
            print("Enter number between 1 to 20.")
        else:
            hollow_butterfly(num)

        choice = input("Do you want to continue program (y/n) : ")

        if (choice == "n"):
            print("Program terminated!")
            break

except ValueError as e:
    print(f"Invalid input : {e}")

except Exception as e:
    print(f"Exception caught : {e}")