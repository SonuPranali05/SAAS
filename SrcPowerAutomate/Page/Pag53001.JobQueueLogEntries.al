
page 55001 "Log Entries Power Automate"
{
    APIGroup = 'apiGroup';
    APIPublisher = 'publisherName';
    APIVersion = 'v1.0';
    ApplicationArea = All;
    Caption = 'jobQueueLogEntries';
    DelayedInsert = true;
    EntityName = 'JobQueueLogEntry';
    EntitySetName = 'JobQueueLogEntries';
    PageType = API;
    SourceTable = "Job Queue Log Entry";
    Editable = false;
    DataAccessIntent = ReadOnly;
    ODataKeyFields = SystemId;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(SystemId; Rec.SystemId)
                {
                    Caption = 'ID System';
                }
                field(id; Rec.ID)
                {
                    Caption = 'System ID';
                }
                field(status; Rec.Status)
                {
                    Caption = 'Status';
                }
                field(objectTypeToRun; Rec."Object Type to Run")
                {
                    Caption = 'Object Type to Run';
                }
                field(objectIDToRun; Rec."Object ID to Run")
                {
                    Caption = 'Object ID to Run';
                }
                field(objectCaptionToRun; Rec."Object Caption to Run")
                {
                    Caption = 'Object Caption to Run';
                }
                field(startDateTime; Rec."Start Date/Time")
                {
                    Caption = 'Start Date/Time';
                }
                field(endDateTime; Rec."End Date/Time")
                {
                    Caption = 'End Date/Time';
                }
                field(errorMessage; Rec."Error Message")
                {
                    Caption = 'Error Message';
                }
                field(entryNo; Rec."Entry No.")
                {
                    Caption = 'Entry No.';
                }
            }
        }
    }
}
