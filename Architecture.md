# Summary
HPCC Systems is designed to solve a set of problems:

1. Clean dirty data
2. Data analysis
3. All data is significant
4. Performance, scalability and reliability

## 1. Clean dirty data

Dirty data can be categorized into the following:

* Unclean data like _incorrect spelling, incorrect age range etc._
* Misclassified data like _incorrect gender classification (male vs. female)_
* Missing values like _city or state in an address_
* Duplication like _repeating customer names or customer identification_
* Noisy data, where the data used to solve the current problem is recorded
* Data value hidden in complex content like _HTML or Text or Video or Images_

Identifying clean vs. dirty data is dependent on the context and the domain. Making assumptions can lead to significant errors. 

The following are three important steps in data cleaning 

### Learn from data 

Let us consider an example to prove the above statement:
[[images/duplicate-names.png]]

An obvious typo is not significant to stop two records from being matched, and records that matched might not be a match.

Learning from data and the knowledge of the domain is important. A technology that enables a learning based approach to solving data problems is needed. 

### Enhance the accuracy of the data by using many versions

Relying on a single version of truth has many drawbacks. Business logic developed using the single version can be wrong because of inaccurate data. 
[[images/many-versions.png]]

The following example shows many versions of the data help accurately identify a person.
[[images/many-versions-example.png]] 

### Standardize

Creating a uniform shape of the data is very important to the downstream analytical processes. Constant changes to the shape (structure) of the data make it hard to program the analytic processes that depend on the data. 


## 2. Data analysis

Assuming that the dirty data problem and managing versions of the data has been solved, analyzing and providing insight from the data will be the next step.

Using the same example of matching "Marcia Marsupial" and "Karen Knagaroo", we can explain the difference between a data cleaning step and an analysis step. Identifying Marcia and Karen as the same person is the responsibility of the clean process. Identifying that this person lived at three addresses is the responsibility of the analysis process. 

The analysis process identifies interesting attributes and entity relations. Attributes are typically aggregation values (count, sum etc.) that can be valuable in building predictive models. 
[[images/analysis-example.png]]

## 3. All data is significant

The biggest mistake in a traditional data warehouse is storing data that is deemed significant. Any other data points are dropped. In addition, because of data storage limitations, exactly one version of the data is stored. Therefore, a very limited data learning environment is produced.

To be successful at data science, the data scientist has to be given all the data to work with. No data is insignificant. 

## 4. Performance, scalability and reliability

Hopefully, a case has been made for a Big Data processing system. Learning from historic data, performing sophisticated analysis and keeping all the data around needs significant processing power, reliability and ultimately scalability.  

# The HPCC Systems design 

The HPCC Systems is comprised of two components: 

The **Thor** component is a cluster that executes programs to clean, standardize and analyze data as a **batch** process.

The **ROXIE** component is a cluster that is similar to Thor in function but is used for **real-time** processing and concurrent usage.

Thor and ROXIE are programs are written in **ECL** (Enterprise Control Language) 

The core design goals for both Thor and Roxie is the same. Both process the data by using a divide and conquer approach. Data is divided into parts and processed in parallel.
[[images/data-parts.png]]

The above is an example of a file with 8 records split into 4 parts with 2 records in each part. Each part is assigned to a process. A 100,000 record file would be split into 4 parts with each part containing 25,000 records.

## Thor

The Thor cluster is based on a master/slave design. Each data partition is processed by a slave process, and a master process manages the slave processes.
[[images/thor-master-slave.png]]

### The Middleware

The Middleware are a set of services that manage Thor clusters. They are responsible for: 

* Accepting program requests, coordinating its execution and returning the results.
* Storing the metadata for data stored on the cluster
* Storing execution results
* A management interface to observe the results, start and stop program executions, and manage the cluster components

The Thor middleware components:
[[images/middleware.png]]

A Thor cluster can run on a single compute node or multiple compute node as show below. 


[[images/thor-single-server.png]]





[[images/thor-multi-server.png]]





Production environments should run the middleware services on a separate node (or nodes). This will help in expanding (in the future) the processing capabilities by adding compute nodes to a single cluster or adding multiple clusters. 

ECL programs are executed on Thor by submitting the program code to the ESP service. The following are the steps:

1. ECL program is written in an IDE and submitted to ESP
2. The program is stored in DALI as a workunit (a logical container for the ECL program and results)
3. The ECLCC server picks up the workunit, determines what you want from your ECL program, then generates C++ code to run the program and compiles it to a DLL (that is stored in the workunit)
4. ECL Agent picks up the compiled workunit and passes it on to the targeted Thor cluster
5. Thor executes the program and reports the results
6. The results are placed in the workunit in DALI and reported back to the IDE


 



