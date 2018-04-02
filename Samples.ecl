

IMPORT Std;

// //Read data from employee and salary files
// getEmployee := DATASET([{1, 'Mary', 'Peters'}, 
//                         {2, 'John', 'Smith'}], 
//                         {STRING1 id, STRING25 first, STRING25 last});


// getSalary := DATASET([{1, 101000}, {2,99000}], 
//                      {STRING1 id, REAL salary});


// //Join the two datasets
// joinEmployeeAndSalary := JOIN(getEmployee, getSalary, 
//                  LEFT.id=RIGHT.id);

// //Output the joined datasets
// OUTPUT(joinEmployeeAndSalary);



              
// //Create a dataset file on disk
// getEmployee := DATASET([{1, 'Mary', 'Peters'}, 
//                         {2, 'John', 'Smith'}], 
//                         {STRING1 id, STRING25 first, STRING25 last});


// OUTPUT(getEmployee,,'~training-samples::in::employee', OVERWRITE);                        

// //Read the sample file twice
// getEmployee1 := DATASET('~training-samples::in::employee', {STRING1 id, STRING25 first, STRING25 last}, THOR);
// getEmployee2 := DATASET('~training-samples::in::employee', {STRING1 id, STRING25 first, STRING25 last}, THOR);

// //Output the results of each of the reads
// OUTPUT(getEmployee1);
// OUTPUT(getEmployee2);

// STD.File.SprayVariable('10.0.0.208',
//        '/var/lib/HPCCSystems/mydropzone/yellow_tripdata_2015-01_10000.csv',
//        ,,,,
//        'mythor',
//        '~training-samples::taxi::in::yellow_tripdata_2015-01.csv',
//        -1,
//        'http://play.hpccsystems.com:8010/FileSpray');

IMPORT STD;

file := '~training-samples::taxi::in::yellow_tripdata_2015-01.csv';

OUTPUT(STD.File.GetLogicalFileAttribute(file,'recordSize'));
OUTPUT(STD.File.GetLogicalFileAttribute(file,'recordCount'));
OUTPUT(STD.File.GetLogicalFileAttribute(file,'size'));
OUTPUT(STD.File.GetLogicalFileAttribute(file,'clusterName'));
OUTPUT(STD.File.GetLogicalFileAttribute(file,'directory'));
OUTPUT(STD.File.GetLogicalFileAttribute(file,'numparts'))