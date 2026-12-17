# TESTED: Q1 -> Q14, no decorator writting, no context managers, no match statements

# Q1:
# similar to set notation as it returns the expression for a range if
# a condition is true

# Q2:
# a)
q2_a = [x for x in range(101) if x % 5 == 0]
# b)
ex_str = ["even", "odd"]
q2_b = [x for x in ex_str if len(x) % 2 == 0]
# c)
ex_str = [0, 2, -2, -3]
q2_c = [x + 1 if x > 0 else x-1 for x in ex_str if x != 0]
# d)
q2_d = [(a, b, c, d) for a in range(2) for b in range(2) for c in range(2) for d in range(2)]
# e)
q2_e = [(a, b, c) for a in range(101) for b in range(101) for c in range(101) 
       if ((a^2) + (b^2)) == (c^2)]

# Q3:
# :=, its used for assignment within an expression. example:
q3 = [x + y for x in range(101) if (y := 3) < x]

# Q4:
# a)
l_A = "abcd"
l_B = "wxyz"
def my_zip2(A, B):
   return [(A[x], B[x]) for x in range(min(len(A), len(B)))]

# b)
l = [1, 2, 3]
l2 = [4, 5, 6]
dot = sum(x*y for x,y in my_zip2(l, l2))

# c)
def my_zip(*lists):
   if len(lists) < 2:
      raise ValueError
   lst = []
   for i in range(len(lists[0])): # for the range of any given list i
      lst.append(tuple(x[i] for x in lists)) # (l1[i], l2[i], ..., ln[i])

   return lst # (l1[0], l2[0], ..., ln[0]), (l1[1], ...), ..., (l1[m], l2[m], ..., ln[m])

# d)
def add_lists(*lists):
   out = my_zip(*lists)
   lst = []
   for i in range(len(lists[0])):
      lst.append(sum(out[i]))

   return lst

# Q5
def v1(lst):
   for i, value in enumerate(lst):
      print(f"{i+1}. {value}")


def v2(lst): # also  v3 jsyk
   return [print(f"{i+1}. {value}") for i, value in enumerate(lst)]


# Q6
def get_max(lst):
   maxim = 0
   if type(lst[0]) == str:
      for _, value in enumerate(lst):
         if len(value) > maxim:
            maxim = len(value)
   else:
      for _, value in enumerate(lst):
         if value > maxim:
            maxim = value

   return maxim

# Q7
# iterator protocol is a way to diferentiate iterators from iterables...
# to be in iterable, a func must have a next() and __iter__() method.
# once out of data, it must raise StopIteration

# Q8
class My_reversed:
   def __init__(self, lst):
      self.lst = lst
      self.index = len(lst) 

   def __iter__(self):
      return self

   def __next__(self):
      if self.index == 0:
         raise StopIteration
      else:
         self.index-=1
         return self.lst[self.index]

# Q9
# means they don't have a next value.

# Q10
class My_enumerate:
   def __init__(self, lst):
      self.lst = lst
      self.i = -1

   def __iter__(self):
      return self

   def __next__(self):
      if self.i == (len(self.lst))-1:
         raise StopIteration
      else:
         self.i+=1
         return self.i, self.lst[self.i]

# Q11
def my_range_gen(a, b):
   x = a -1
   while(x < b-1):
      x+=1
      yield x

def my_zip2_gen(A, B):
   for x in range(len(A)):
      yield (A[x], B[x])

# Q12:
def longer_than_gen(n, lst):
   for i in range(len(lst)):
      if n < len(lst[i]):
         yield lst[i]

# Q13:
def lines_of_file_gen(filename):
   with open(filename) as l:
      for x, line in enumerate(l):
         line = line.strip()
         yield x, line

# Q14:
def make_bounds_checker(min, max):
   def checker(x):
      return (min < x < max)
   return checker

good_score = make_bounds_checker(0, 100)
print(good_score(50)) # True
print(good_score(101)) # False

is_teen = make_bounds_checker(13, 19)
print(is_teen(15)) # True
print(is_teen(12)) # False
print(is_teen(20)) # False

def enumerate_rev(lst):
   for x in range(len(lst)):
      i = len(lst) -x -1
      yield lst[i], i

lst = ["cup", "bar", "hat", "bag"]
for value in enumerate_rev(lst):
   print(value)