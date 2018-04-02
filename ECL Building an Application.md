# Summary

Building an ECL application involves six steps:

1. Defining the ECL application project structure
2. Understanding the cluster setup
3. Importing the data into Thor
4. Understanding the raw input formats
5. Converting raw input formats to standard formats
6. Performing analysis

To understand these steps, let us consider a concrete example. We will start with Todd Schneider's excellent project at https://github.com/toddwschneider/nyc-taxi-data. The data contains 1.3 billion taxi and Uber trips originating in New York City. 

The first step in building an ECL application is to build a simplistic approach to quickly consume the data and to complete the first two steps above. To accomplish this, it is best to consider a smaller subset of the Taxi dataset. It will make it easier and faster to accomplish the tasks.

# 1. Defining the ECL application project structure

We will VS Code with the ECL plugin as our IDE for this project.

1. Create a folder called ECL_Tutorial. Open the folder in the VS Code editor. This will act as the projects working directory.
2. Create another folder called Taxi under ECL_Tutorial
3. Create the following files under Taxi:

**Files.ecl**

Contains all the layout definitions for all the files used in the project. 

**Data_Import_Job.ecl**

Contains the code to import data from the landing zone into Thor

**Data_Import_Validate_Job.ecl**

Contains the code to validate a data import

**Data_Export_Job.ecl**

Contains the code to export the data from Thor into the landing zone

**Clean_Job.ecl**

Job that cleans and converts raw data to a cleaned version

**Analyze_Job.ecl**

Perform analysis

Edit the Files.ecl to add:

```ecl
EXPORT Files := MODULE

    EXPORT Landing_Zone := MODULE
       taxi_file_path := '/var/lib/HPCCSystems/mydropzone/yellow_tripdata_2015-01_10000.csv';
    END;

    EXPORT Raw := MODULE
       taxi_file_path := '~training-samples::taxi::in::yellow_tripdata_2015-01.csv';
    END;

    EXPORT Cleaned := MODULE
       taxi_file_path := ''; 
    END;

    EXPORT Enriched := MODULE
       taxi_file_path := '';    
    END;

END;

```

# 2. Understanding the cluster setup

One AWS Instance running Thor, ROXIE, Middleware Services and the Landing Zone. The instance IP address is 10.0.0.208 in the case of our example. For Thor, we have setup four slave processes. ROXIE is setup as a single process.


# 3. Importing the data into Thor

A 10,000 record CSV data is available on the HPCC Systems playground [[landing zone|http://play.hpccsystems.com:8010/?Widget=ECLPlaygroundWidget]]

HPCC System services are based on a micro services architecture. For importing a file the **FileSpray** service is used. Since the file **yellow_tripdata_2015-01_10000.csv** is available on the landing zone server (10.0.0.208) and is mapped to the directory /var/lib/HPCCSystems/mydropzone. To import the data, we can write an ECL program with the following action:

Edit the Data_Import_Job.ecl and add the following code:

```ecl
IMPORT STD;
IMPORT Taxi;

STD.File.SprayVariable('10.0.0.208',
       Taxi.Files.Landing_Zone.taxi_file_path,
       ,,,,
       'mythor',
       Taxi.Files.Raw.taxi_file_path,
       -1,
       'http://play.hpccsystems.com:8010/FileSpray',,TRUE);

```

Execute the code using the VS Code debugger and view the results in the ECL Watch output

We could import the file using an user interface, but we want to demonstrate the power of the HPCC Systems micro services. You can invoke these services from any programming language by calling the services end point. In our example, we demonstrate an ECL program invoking the service.

If the program executes correctly, you will see a complete status. Alternatively, if there was an error, you will see an error message.

You can also verify that the file has been correctly sprayed by querying the logical file attributes:

Edit the **Data_Import_Validate_Job.ecl** and add the following code:

```ecl
IMPORT STD;
IMPORT Taxi;

file := Taxi.Files.Raw.taxi_file_path;

OUTPUT(STD.File.GetLogicalFileAttribute(file,'recordSize'),NAMED('Record_Size'));
OUTPUT(STD.File.GetLogicalFileAttribute(file,'recordCount'),NAMED('Record_Count'));
OUTPUT(STD.File.GetLogicalFileAttribute(file,'size'),NAMED('File_Size'));
OUTPUT(STD.File.GetLogicalFileAttribute(file,'clusterName'),NAMED('Cluster_Name'));
OUTPUT(STD.File.GetLogicalFileAttribute(file,'directory'),NAMED('Directory'));
OUTPUT(STD.File.GetLogicalFileAttribute(file,'numparts'),NAMED('Data_Parts'));
```

Execute the code using the VS Code debugger and view the results in the ECL Watch output

One of the key features of ECL and HPCC Systems, is the concept of dynamic schema binding. That is, a runtime binding of an ECL Dataset to a layout that matches the format of the file. Let us modify the **Files.ecl** to demonstrate this capability.

Modify the Raw module definition to add the layout for the input file and then bind it to a dataset. 

```ecl
    EXPORT Raw := MODULE
        EXPORT taxi_file_path := '~training-samples::taxi::in::yellow_tripdata_2015-01.csv';

        EXPORT taxi_layout := RECORD
            STRING  vendor_id;
            STRING  tpep_pickup_datetime;
            STRING  tpep_dropoff_datetime;
            STRING  passenger_count;
            STRING  trip_distance;
            STRING  pickup_longitude;
            STRING  pickup_latitude;
            STRING  rate_code_id;
            STRING  store_and_fwd_flag;
            STRING  dropoff_longitude;
            STRING  dropoff_latitude;
            STRING  payment_type;
            STRING  fare_amount;
            STRING  extra;
            STRING  mta_tax;
            STRING  tip_amount;
            STRING  tolls_amount;
            STRING  improvement_surcharge;
            STRING  total_amount;
        END;

        EXPORT taxi_ds := DATASET(taxi_file_path, taxi_layout, CSV(HEADING(1)));
    END;
```

Now, modify the **Data_Import_Validate_Job.ecl** to add an OUTPUT step to visually validate the progress using ECL Watch

```ecl
IMPORT STD;
IMPORT Taxi;

file := Taxi.Files.Raw.taxi_file_path;

.......
.......

OUTPUT(Taxi.Files.Raw.taxi_ds,,NAMED('Raw_Taxi_Data'));
```
