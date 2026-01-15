table 52001 "52001_ Car Table"
{
    Caption = '52001_ Car Table';
    DataClassification = ToBeClassified;


    fields
    {
        field(1; "Model No"; Code[20])
        {
            Caption = 'Model No';
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(3; Brand; Code[20])
        {
            Caption = 'Brand';
        }
        field(4; Power; Integer)
        {
            Caption = 'Power';
        }
        field(5; "Engine Type"; Enum "Engine Type")
        {
            Caption = 'Engine Type';
        }
        field(10; ID; Guid)
        {
            Caption = 'ID';
        }
    }
    keys
    {
        key(PK; "Model No")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    begin
        ID := CreateGuid();
    end;
}
