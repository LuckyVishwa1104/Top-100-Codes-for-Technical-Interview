# pyhton program to print butterfly star pattern

def star(rng):
    for i in range(rng):
        print("*", end=" ")

def butterfly_pattern(num):
    rng = 0
    for i in range(1,num*2):
        if i <= num:
            rng = i
        else:
            rng = num*2 - i
        star(rng)
        for l in range (2*(num - rng)):
            print(" ", end=" ")
        star(rng)
        print()

try:
    while(True):
        num = int(input("Enter number between 1 to 20: "))

        if(num<0 or num>20):
            print("Enter number between 1 to 20.")
        else:
            butterfly_pattern(num)

        choice = input("Do you want to continue program (y/n) : ")

        if (choice == "n"):
            print("Program terminated!")
            break

except ValueError as e:
    print(f"Invalid input : {e}")

except Exception as e:
    print(f"Exception caught : {e}")

    