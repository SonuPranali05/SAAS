tableextension 99901 GLAccount_Extn extends "G/L Account"
{
    fields
    {
        // Add changes to table fields here
        field(99900; "Charge Item"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(99901; "ZATCA CODE"; Code[50])
        {
            DataClassification = ToBeClassified;
            TableRelation = "ZATCA CODE".Number;
        }
        field(99903; "Arabic Description"; text[100])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
    // Add changes to keys here
    }
    fieldgroups
    {
    // Add changes to field groups here
    }
    var myInt: Integer;
}
