tableextension 99903 Customer_Extn extends Customer
{
    fields
    {
        field(99900; "CR Number"; Text[30])
        {
        }
        field(99901; state; Text[100])
        {
            Caption = 'state';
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
        field(99902; "State Arabic"; Text[100])
        {
            Caption = 'State Arabic';
            DataClassification = SystemMetadata;
        }
        field(99903; "District"; Text[100])
        {
            Caption = 'District';
            DataClassification = SystemMetadata;
            TableRelation = "ZATCA District Master".District;

            trigger OnValidate()
            var
                myInt: Integer;
            begin
                RecDistrict.RESET;
                RecDistrict.SETRANGE(District, District);
                IF RecDistrict.FINDFIRST THEN Rec."District Arabic":=RecDistrict."District Arabic";
            end;
        }
        field(99904; "District Arabic"; Text[100])
        {
            Caption = 'District Arabic';
            DataClassification = SystemMetadata;
        }
        field(99905; "House/Apartment No."; text[50])
        {
            Caption = 'House/Apartment No.';
            DataClassification = SystemMetadata;
        }
        FIELD(99912; "Buyer ID Type"; Code[20])
        {
            caption = 'Buyer ID Type / Scheme ID';
            DataClassification = SystemMetadata;
            TableRelation = BuyerIdentificationCode.SchemeID;
        }
        field(99906; "Buyer ID"; Code[20])
        {
            Caption = 'Buyer ID';
            DataClassification = SystemMetadata;

            trigger OnValidate()
            var
                length: Integer;
                I: INTEGER;
            begin
                Length:=STRLEN(rec."Buyer ID");
                FOR i:=1 TO Length DO BEGIN
                    IF NOT(COPYSTR(rec."Buyer ID", i, 1)IN['a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n', 'o', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y', 'z', 'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', 'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z', '1', '2', '3', '4', '5', '6', '7', '8', '9', '0'])THEN error('Buyer ID should have only alphanumeric values.');
                END;
            end;
        }
        // field(99907; "Customer Type"; Enum "ZATCA Invoice Type")
        // {
        //     Caption = 'Customer Type';
        //     DataClassification = SystemMetadata;
        // }
        field(99908; "Address Arabic"; text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(99909; "Address 2 Arabic"; text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(99910; PlotNo; text[50])
        {
            DataClassification = ToBeClassified;
        }
        modify("Post Code")
        {
        trigger OnBeforeValidate()
        var
            myInt: Integer;
            RecPostCode: Record "Post Code";
        begin
            RecPostCode.RESET;
            RecPostCode.SETRANGE(Code, "Post Code");
            IF RecPostCode.FINDFIRST THEN;
            Error('Post code %1 does not exixts.', "Post Code");
        end;
        }
    }
    var RecState: Record "ZATCA State Master";
    RecDistrict: Record "ZATCA District Master";
}
