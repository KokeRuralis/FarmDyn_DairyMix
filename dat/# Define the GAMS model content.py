# Define the GAMS model content
gams_model = """
* Simple Linear Programming Example

Sets
    i  resources /r1*r2/;

Parameters
    a(i)  coefficient matrix
           /r1 1, r2 2/
    b(i)  right hand side
           /r1 14, r2 0/
    c(j)  objective coefficients
           /x 3, y 5/;

Variables
    x  first decision variable
    y  second decision variable
    z  objective variable;

Equations
    obj  define objective function
    con1 first constraint
    con2 second constraint
    con3 third constraint;

obj .. z =e= 3*x + 5*y;
con1 .. x + 2*y =l= 14;
con2 .. 3*x - y =g= 0;
con3 .. x - y =l= 2;

Model simpleLP /all/;
Solve simpleLP using lp maximizing z;

Display x.l, y.l, z.l;
"""

# Write the content to a .gms file
with open("trunk\dat\simpleLP.gms", "w") as file:
    file.write(gams_model)
print("GAMS model written to simpleLP.gms")
