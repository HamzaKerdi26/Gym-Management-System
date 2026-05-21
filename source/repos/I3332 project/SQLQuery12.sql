ALTER TABLE Classes
ADD CONSTRAINT CHK_Class_Time
CHECK (StartTime < EndTime);