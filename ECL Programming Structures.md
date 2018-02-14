# Summary

ECL was invented with the purpose of being a concise programming language. A single line of ECL can be very powerful. An example:

```ecl
getEmployee := DATASET([{1, 'Mary', 'Peters'}, 
                        {2, 'John', 'Smith'}], 
                        {STRING1 id, STRING25 first, STRING25 last});

getSalary := DATASET([{1, 101000}, {2,99000}], 
                     {STRING1 id, REAL salary});


//Join the two datasets
joinEmployeeAndSalary := JOIN(getEmployee, getSalary, 
                 LEFT.id=RIGHT.id);

//Output the results of the join
OUTPUT(joinEmployeeAndSalary);
```

this is the same program that is used in the [[ECL Introduction|ECL Introduction]] page. The same code can be written in a single line:


```ecl
OUTPUT(

  JOIN(  
    
    DATASET([{1, 'Mary', 'Peters'}, 
                        {2, 'John', 'Smith'}], 
                        {STRING1 id, STRING25 first, STRING25 last}),

    DATASET([{1, 101000}, {2,99000}], 
                     {STRING1 id, REAL salary}),

    LEFT.id=RIGHT.id                  

  ) 

);

```
[[Try the code here|http://play.hpccsystems.com:8010/?Widget=ECLPlaygroundWidget]]

Notice that the generated data flow graph for both the programs remain exactly the same. Hence, confirming that the ECL programmer codes the "what" and the "how" is decided by the ECL compiler.

While writing concise code is great for developing small programs, it is not an option for large programs. Readability and code reuse will be affected.  The following section is an introduction to the ECL programming structures.

# ECL Programming Structures

## An Action

As shown in the previous example, an ECL program can be one statement. OUTPUT is a function that has an intent of producing a result. Such functions are called as Actions in ECL. If an ECL program was to be compiled and executed on Thor, it will need at least one Action contained in it. 

```ecl
OUTPUT('Hello World');
```

or

```ecl
JOIN(  
    
    DATASET([{1, 'Mary', 'Peters'}, 
                        {2, 'John', 'Smith'}], 
                        {STRING1 id, STRING25 first, STRING25 last}),

    DATASET([{1, 101000}, {2,99000}], 
                     {STRING1 id, REAL salary}),

    LEFT.id=RIGHT.id                  

); 
```


## An Activity Declaration 

The other functions like JOIN, DATASET can also be treated as an OUTPUT if they are declared without a "label := ". If they are accompanied by a label, they are treated as a declaration of an activity.

```ecl
getEmployee := DATASET([{1, 'Mary', 'Peters'}, 
                        {2, 'John', 'Smith'}], 
                        {STRING1 id, STRING25 first, STRING25 last});
```

"getEmployee" is a label for reading the employee data. It does not really read the data. 

