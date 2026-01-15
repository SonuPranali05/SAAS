Table 99900 "ZATCA CODE"
{
    LookupPageID = "ZATCA Code";
    DrillDownPageID = "ZATCA Code";

    fields
    {
        field(1; Number; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Name; Text[100])
        {
            DataClassification = ToBeClassified;
        }
    }
    KEYS
    {
        key(PK1; Number)
        {
            Clustered = true;
        }
    }
    FIELDGROUPS
    {
    }
}
