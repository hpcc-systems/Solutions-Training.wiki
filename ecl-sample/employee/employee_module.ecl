EXPORT Employee_Module := MODULE
    EXPORT Employee_Layout := RECORD
        STRING1 id;
        STRING25 first;
        STRING25 last;
    END;
    
    EXPORT DATASET getEmployee (STRING filePath) := FUNCTION 
        RETURN DATASET(filePath,  Employee_Layout, THOR);
    END;
END;