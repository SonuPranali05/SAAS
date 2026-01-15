table 99905 "ZATCA eInvoice Log Entry"
{
    DataPerCompany = false;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(2; "Document Type";Enum GlobalDocTypeCT)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(3; "Document No."; Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(4; "Log Date"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(5; "Log Time"; Time)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(6; "Invoice Hash"; Text[100])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(7; UUID; Text[100])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(8; Request; BLOB)
        {
            DataClassification = ToBeClassified;
            SubType = Bitmap;
        }
        field(9; Response; BLOB)
        {
            DataClassification = ToBeClassified;
            SubType = Bitmap;
        }
        field(10; Status; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Response Text1"; text[2048])
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Response Text2"; text[2048])
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Transaction Type";Enum "ZATCA Invoice Type")
        {
        // FieldClass = FlowField;
        // CalcFormula = lookup("Sales Invoice Header"."Invoice Type" WHERE("No." = FIELD("Document No.")));            
        }
        field(14; Company; Text[250])
        {
        // FieldClass = FlowField;
        // CalcFormula = lookup("Sales Invoice Header"."Invoice Type" WHERE("No." = FIELD("Document No.")));            
        }
        field(15; PIH; text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(16; ICV; text[10])
        {
            DataClassification = ToBeClassified;
        }
        field(17; QrCodeStatus; text[60])
        {
            DataClassification = ToBeClassified;
        }
        field(18; InvoiceStatus; text[60])
        {
            DataClassification = ToBeClassified;
        }
        field(19; InvoiceType; text[60])
        {
            DataClassification = ToBeClassified;
        }
        field(20; IssueDate; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(21; IssueTime; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(22; GeneratedDate; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(23; GeneratedTime; Time)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Entry No.")
        {
        }
    }
    fieldgroups
    {
    }
    var ReadingDataSkippedMsg: Label 'Loading field %1 will be skipped because there was an error when reading the data.\To fix the current data, contact your administrator.\Alternatively, you can overwrite the current data by entering data in the field.';
    procedure GetLastEntry(): Integer var
        ZatcaeInvLogEntry: Record "ZATCA eInvoice Log Entry";
    begin
        ZatcaeInvLogEntry.RESET();
        IF ZatcaeInvLogEntry.FINDLAST()THEN EXIT(ZatcaeInvLogEntry."Entry No.")
        ELSE
            EXIT(0);
    end;
    procedure GetRequestText()CCSIDbinarySecurityTokenText: Text var
        InStream: InStream;
    begin
        CALCFIELDS(Rec.Request);
        Rec.Request.CREATEINSTREAM(InStream, TEXTENCODING::UTF8);
        EXIT(TryReadAsTextWithSepAndFieldErrMsg(InStream, LFSeparator(), FIELDNAME(Request)));
    end;
    [TryFunction]
    procedure TryReadAsTextWithSeparator(InStream: InStream; LineSeparator: Text; var Content: Text)
    begin
        Content:=ReadAsTextWithSeparator(InStream, LineSeparator);
    end;
    procedure LFSeparator(): Text var
        LF: array[1]of Char;
    begin
        EXIT('/');
    end;
    local procedure ReadAsTextWithSeparator(InStream: InStream; LineSeparator: Text)Content: Text var
        ContentLine: Text;
        Tb: TextBuilder;
    begin
        //Tb := Tb.StringBuilder;
        InStream.READTEXT(ContentLine);
        Tb.Append(ContentLine);
        WHILE NOT InStream.EOS DO BEGIN
            InStream.READTEXT(ContentLine);
            Tb.Append(LineSeparator);
            Tb.Append(ContentLine);
        END;
        EXIT(Tb.ToText());
    end;
    procedure TryReadAsTextWithSepAndFieldErrMsg(InStream: InStream; LineSeparator: Text; FieldCaption: Text)Content: Text begin
        IF NOT TryReadAsTextWithSeparator(InStream, LineSeparator, Content)THEN MESSAGE(ReadingDataSkippedMsg, FieldCaption);
        EXIT(Content);
    end;
    procedure GetResponseText()CCSIDbinarySecurityTokenText: Text var
        InStream: InStream;
    begin
        CALCFIELDS(Rec.Response);
        Rec.Response.CREATEINSTREAM(InStream, TEXTENCODING::UTF8);
        EXIT(TryReadAsTextWithSepAndFieldErrMsg(InStream, LFSeparator(), FIELDNAME(Response)));
    end;
}
