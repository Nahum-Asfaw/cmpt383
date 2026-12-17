# Q1:
def make_multiplier(factor):
    def mult(x):
        return factor * x
    return mult

double = make_multiplier(2)
print(double(4))

# Q2:
def make_tagger(tag):
    def idgaf(x):
        return f"<{tag}>{x}</{tag}>"
    return idgaf

bold = make_tagger('b')
print(bold('hello'))

# Q3:
def make_accumulator(start=0):
    total = start
    def accumulator(x):
        nonlocal total
        total += x
        return total
    return accumulator

# Q4:
def make_limited_func(f, limit):
    calls = 0
    def run(x):
        nonlocal calls
        if calls >= limit:
            return None
        calls +=1
        return f(x)
    return run

def square(x):
    return x * x

limited_square = make_limited_func(square, 2)
print(limited_square(3))  # 9
print(limited_square(4))  # 16
print(limited_square(5))  # None

# Q5:
def make_account(init):
    bal = init
    def deposit(x):
        nonlocal bal
        bal += x

    def withdraw(x):
        nonlocal bal
        if (bal > x):
            bal -= x

    def get_balance():
        nonlocal bal
        return bal

    return deposit, withdraw, get_balance

deposit, withdraw, get_balance = make_account(100)
print(get_balance())  # 100
deposit(50)    # 150
withdraw(200)  # 150 (insufficient funds, unchanged)
withdraw(40)   # 110
print(get_balance())  # 110