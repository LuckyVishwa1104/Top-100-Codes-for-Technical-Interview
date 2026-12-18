# python program to print a hollow diamond star pattern

def hollow_diamond(num):
    for ii in range(1, num*2):
        if (ii>num):
            range_value = ii - num
        else:
            range_value = num - ii

        for jj in range(range_value):
            print(" ", end=" ")
        for kk in range(2*(num-range_value)-1):
            # print("*", end=' ')
            if(kk==0 or kk==2*(num-range_value)-1-1):
                print("*", end=" ")
            else:
                print(" ", end=" ")
        print()        
    pass

try:
    while(True):
        num = int(input("Enter number between 1 to 20: "))

        if(num<0 or num>20):
            print("Enter number between 1 to 20.")
        else:
            hollow_diamond(num)

        choice = input("Do you want to continue program (y/n) : ")

        if (choice == "n"):
            print("Program terminated!")
            break

except ValueError as e:
    print(f"Invalid input : {e}")

except Exception as e:
    print(f"Exception caught : {e}")
