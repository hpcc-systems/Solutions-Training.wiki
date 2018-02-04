# Summary
HPCC Systems is designed to solve a set of problems:

1. Find and clean dirty data (what is dirty today might be valuable tomorrow)
2. Manage many versions of data (each version can be uniquely valuable)
3. Manage the overall data workflow from data collection to analysis 

Let us consider each problems in the following sections.

# The Dirty Data Problem

Dirty data can be categorized into the following:

* Unclean data like _incorrect spelling, incorrect age range etc._
* Misclassified data like _incorrect gender classification (male vs. female)_
* Missing values like _city or state in an address_
* Duplication like _repeating customer names or customer identification_
* Noisy data, where the data used to solve the current problem is recorded
* Data value hidden in complex content like _HTML or Text or Video or Images_

Identifying clean vs. dirty data is dependent on the context and the domain. Making assumptions can lead to significant errors. 

Let us consider an example to prove the above statement:

[[images/duplicate-names.png]]

An obvious typo is not significant to stop two records from being matched, and records that matched might not be a match.

Learning from data and the knowledge of the domain is important. A technology that enables a learning based approach to solving data problems is needed. 

# Manage many versions of data

Relying on a single version of truth has many drawbacks. Business logic developed using the single version can be wrong because of inaccurate data. 

[[images/many-versions.png]]

The following example shows how many versions of the data help accurately identify a person.

[[images/many-versions-example.png]] 

