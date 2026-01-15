table 99904 "ZATCA e-Invoice Setup"
{
    fields
    {
        field(1; "Primary Key"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Reporting Version"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "x-cleartax-auth-token"; Text[254])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "ClearTax eInvoice Generate API"; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(5; vat; text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(10; "ClearTax PDFA3 Generate URL"; Text[255])
        {
            DataClassification = ToBeClassified;
        }
        field(11; "File Save On Directory"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(12; "ZATCA Enabled"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(19; DeviceId; text[50])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Primary Key")
        {
        }
    }
    fieldgroups
    {
    }
    var ReadingDataSkippedMsg: Label 'Loading field %1 will be skipped because there was an error when reading the data.\To fix the current data, contact your administrator.\Alternatively, you can overwrite the current data by entering data in the field.';
    // procedure SetCertificate(CertificateText: Text)
    // var
    //     OutStream: OutStream;
    // begin
    //     CLEAR(Rec.Certificate);
    //     Certificate.CREATEOUTSTREAM(OutStream, TEXTENCODING::UTF8);
    //     OutStream.WRITETEXT(CertificateText);
    //     MODIFY();
    // end;
    // procedure GetCertificate() CertificateText: Text
    // var
    //     InStream: InStream;
    // begin
    //     CALCFIELDS(Rec.Certificate);
    //     Certificate.CREATEINSTREAM(InStream, TEXTENCODING::UTF8);
    //     EXIT(TryReadAsTextWithSepAndFieldErrMsg(InStream, LFSeparator(), FIELDNAME(Certificate)));
    // end;
    // procedure SetPrivatKey(PrivatKeyText: Text)
    // var
    //     OutStream: OutStream;
    // begin
    //     CLEAR(Rec."Private Key");
    //     "Private Key".CREATEOUTSTREAM(OutStream, TEXTENCODING::UTF8);
    //     OutStream.WRITETEXT(PrivatKeyText);
    //     MODIFY();
    // end;
    // procedure GetPrivatKey() PrivatKeyText: Text
    // var
    //     InStream: InStream;
    // begin
    //     CALCFIELDS(Rec."Private Key");
    //     "Private Key".CREATEINSTREAM(InStream, TEXTENCODING::UTF8);
    //     EXIT(TryReadAsTextWithSepAndFieldErrMsg(InStream, LFSeparator(), FIELDNAME("Private Key")));
    // end;
    // procedure SetPIH(PIHText: Text)
    // var
    //     OutStream: OutStream;
    // begin
    //     CLEAR(Rec.PIH);
    //     PIH.CREATEOUTSTREAM(OutStream, TEXTENCODING::UTF8);
    //     OutStream.WRITETEXT(PIHText);
    //     MODIFY();
    // end;
    // procedure GetPIHKey() PIHText: Text
    // var
    //     InStream: InStream;
    // begin
    //     CALCFIELDS(Rec.PIH);
    //     PIH.CREATEINSTREAM(InStream, TEXTENCODING::UTF8);
    //     EXIT(TryReadAsTextWithSepAndFieldErrMsg(InStream, LFSeparator(), FIELDNAME(PIH)));
    // end;
    procedure TryReadAsTextWithSepAndFieldErrMsg(InStream: InStream; LineSeparator: Text; FieldCaption: Text)Content: Text begin
        IF NOT TryReadAsTextWithSeparator(InStream, LineSeparator, Content)THEN MESSAGE(ReadingDataSkippedMsg, FieldCaption);
        EXIT(Content);
    end;
    [TryFunction]
    procedure TryReadAsTextWithSeparator(InStream: InStream; LineSeparator: Text; Content: Text)
    begin
        Content:=ReadAsTextWithSeparator(InStream, LineSeparator);
    end;
    procedure ReadAsTextWithSeparator(InStream: InStream; LineSeparator: Text)Content: Text var
        ContentLine: Text;
        Tb: TextBuilder;
    begin
        InStream.READTEXT(ContentLine);
        Tb.Append(ContentLine);
        WHILE NOT InStream.EOS DO BEGIN
            InStream.READTEXT(ContentLine);
            Tb.Append(LineSeparator);
            Tb.Append(ContentLine);
        END;
        EXIT(Tb.ToText());
    end;
    procedure LFSeparator(): Text[1]var
        LF: Char;
    begin
        //LF := 10; // Line feed, '\n'
        //EXIT(FORMAT(LF));
        EXIT('/');
    end;
}
