tableextension 99902 CompanyInfo_Extn extends "Company Information"
{
    fields
    {
        field(99900; state; Text[100])
        {
            Caption = 'State';
            DataClassification = SystemMetadata;
            TableRelation = "ZATCA State Master".State;

            trigger OnValidate()
            var
                myInt: Integer;
            begin
                RecState.RESET;
                RecState.SETRANGE(State, State);
                IF RecState.FINDFIRST THEN Rec."State Arabic":=RecState."State Arabic";
            end;
        }
        field(99901; "State Arabic"; Text[100])
        {
            Caption = 'State Arabic';
            DataClassification = SystemMetadata;
        }
        field(99902; "District Name"; Text[100])
        {
            Caption = 'District Name';
            DataClassification = SystemMetadata;
            TableRelation = "ZATCA District Master".District;

            trigger OnValidate()
            var
            begin
                RecDistrict.RESET;
                RecDistrict.SETRANGE(District, "District Name");
                IF RecDistrict.FINDFIRST THEN Rec."District Arabic":=RecDistrict."District Arabic";
            end;
        }
        field(99903; "District Arabic"; Text[100])
        {
            Caption = 'District Arabic';
            DataClassification = SystemMetadata;
        }
        field(99904; "Building No"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(99905; "CR No."; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(99906; "Address Arabic"; text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(99907; "Address Arabic2"; text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(99908; PlotNo; text[10])
        {
            DataClassification = ToBeClassified;
        }
    }
    var RecState: Record "ZATCA State Master";
    RecDistrict: Record "ZATCA District Master";
    RecPostCode: Record "Post Code";
}
