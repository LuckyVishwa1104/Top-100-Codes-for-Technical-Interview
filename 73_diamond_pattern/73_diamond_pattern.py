# python program to print diamond star pattern

def diamond_pattern(num):
    for i in range(1, num+1):
        for j in range(num-i):
            print(" ", end=" ")
        for k in range(2*i - 1):
            print("*", end=" ")
        print()

    for o in range(num-1, 0, -1):
        for l in range(num - o):
            print(" ", end=" ")
        for m in range(2*o - 1):
            print("*", end=" ")
        print()

def diamond_pattern_optimize(num):
    for ii in range(1, num*2):
        if (ii>num):
            range_value = ii - num
        else:
            range_value = num - ii

        for jj in range(range_value):
            print(" ", end=" ")
        for kk in range(2 * (num - range_value) - 1):
            print("*", end=" ")
        print()
        
try:
    while(True):
        num = int(input("Enter number between 1 to 20: "))

        if(num<0 or num>20):
            print("Enter number between 1 to 20.")
        else:
            # diamond_pattern(num)
            diamond_pattern_optimize(num)

        choice = input("Do you want to continue program (y/n) : ")

        if (choice == "n"):
            print("Program terminated!")
            break

except ValueError as e:
    print(f"Invalid input : {e}")

except Exception as e:
    print(f"Exception caught : {e}")
