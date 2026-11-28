# square start pattern

def square_patter(n):
    for i in range(n):
        for j in range(n):
            print("*", end=" ")
        print()
            
try:

    while (True):
        n = int(input("Enter the number : "))

        if not (1 <= n <= 20):
            print("Enter the number in range 1 to 20")

        else:
            square_patter(n)

        choice = input("Do you want to continue program (y/n) :")
        if (choice == "n"):
            print("Program finished!")
            break

except Exception as e:
    print("Something went wrong :", e)
