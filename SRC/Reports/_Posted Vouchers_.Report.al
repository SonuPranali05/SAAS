report 50003 "Posted Vouchers"
{
    DefaultLayout = RDLC;
    RDLCLayout = './SRC/Report/RDL/PostedVoucher.rdl';
    Caption = 'SATS Posted Voucher';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;

    dataset
    {
        dataitem("G/L Entry"; "G/L Entry")
        {
            DataItemTableView = sorting("Document No.", "Posting Date")order(descending);
            RequestFilterFields = "Posting Date", "Document No.";

            column(VoucherSourceDesc; SourceDesc)
            {
            }
            column(DocumentNo_GLEntry; "Document No.")
            {
            }
            column(PostingDateFormatted; DateLbl + FORMAT("Posting Date"))
            {
            }
            column(CompanyInformationAddress; CompanyInformation.Address + ' ' + CompanyInformation."Address 2" + '  ' + CompanyInformation.City)
            {
            }
            column(CompanyInformationName; CompanyInformation.Name)
            {
            }
            column(CreditAmount_GLEntry; "Credit Amount")
            {
            }
            column(DebitAmount_GLEntry; "Debit Amount")
            {
            }
            column(DrText; DrText)
            {
            }
            column(GLAccName; GLAccName)
            {
            }
            column(DimensionDescription; DimensionDescription)
            {
            }
            column(CrText; CrText)
            {
            }
            column(DebitAmountTotal; DebitAmountTotal)
            {
            }
            column(CreditAmountTotal; CreditAmountTotal)
            {
            }
            column(ChequeDetail; ChequeNoLbl + ChequeNo + DatedLbl + FORMAT(ChequeDate))
            {
            }
            column(ChequeNo; ChequeNo)
            {
            }
            column(ChequeDate; ChequeDate)
            {
            }
            column(RsNumberText1NumberText2; RsLbl + NumberText[1] + ' ' + NumberText[2])
            {
            }
            column(EntryNo_GLEntry; "Entry No.")
            {
            }
            column(PostingDate_GLEntry; "Posting Date")
            {
            }
            column(TransactionNo_GLEntry; "Transaction No.")
            {
            }
            column(VoucherNoCaption; VoucherNoCaptionLbl)
            {
            }
            column(CreditAmountCaption; CreditAmountCaptionLbl)
            {
            }
            column(DebitAmountCaption; DebitAmountCaptionLbl)
            {
            }
            column(ParticularsCaption; ParticularsCaptionLbl)
            {
            }
            column(AmountInWordsCaption; AmountInWordsCaptionLbl)
            {
            }
            column(PreparedByCaption; PreparedByCaptionLbl)
            {
            }
            column(CheckedByCaption; CheckedByCaptionLbl)
            {
            }
            column(ApprovedByCaption; ApprovedByCaptionLbl)
            {
            }
            column(curr_Code; curr_Code)
            {
            }
            //dataitem(LineNarration; "Posted Narration")
            //{
            //   DataItemLink = "Transaction No." = field("Transaction No."),
            //                "Entry No." = field("Entry No.");
            // DataItemTableView = sorting("Entry No.", "Transaction No.", "Line No.");
            //column(Narration_LineNarration; Narration)
            //{
            //}
            //column(PrintLineNarration; PrintLineNarration)
            // {
            //}
            //trigger OnAfterGetRecord()
            //begin
            //  if PrintLineNarration then begin
            //    PageLoop := PageLoop - 1;
            //  LinesPrinted := LinesPrinted + 1;
            //end;
            //end;
            // }
            dataitem(Integer; Integer)
            {
                DataItemTableView = sorting(Number);

                column(IntegerOccurcesCaption; IntegerOccurcesCaptionLbl)
                {
                }
                trigger OnAfterGetRecord()
                begin
                    PageLoop:=PageLoop - 1;
                end;
                trigger OnPreDataItem()
                begin
                    GLEntry.SetCurrentKey("Document No.", "Posting Date", Amount);
                    GLEntry.Ascending(false);
                    GLEntry.SetRange("Posting Date", "G/L Entry"."Posting Date");
                    GLEntry.SetRange("Document No.", "G/L Entry"."Document No.");
                    GLEntry.FindLast();
                    if not(GLEntry."Entry No." = "G/L Entry"."Entry No.")then CurrReport.Break();
                    SetRange(Number, 1, PageLoop)end;
            }
            //dataitem(PostedNarration1; "Posted Narration")
            //{
            //  DataItemLink = "Transaction No." = field("Transaction No.");
            //DataItemTableView = sorting("Entry No.", "Transaction No.", "Line No.")
            //                  where("Entry No." = filter(0));
            //column(Narration_PostedNarration1; Narration)
            // {
            // }
            // column(NarrationCaption; NarrationCaptionLbl)
            // {
            // }
            //trigger OnPreDataItem()
            //begin
            //  GLEntry.SetCurrentKey("Document No.", "Posting Date", Amount);
            //  GLEntry.Ascending(false);
            //  GLEntry.SetRange("Posting Date", "G/L Entry"."Posting Date");
            //  GLEntry.SetRange("Document No.", "G/L Entry"."Document No.");
            //  GLEntry.FindLast();
            //  if not (GLEntry."Entry No." = "G/L Entry"."Entry No.") then
            //    CurrReport.Break();
            //end;
            //}
            trigger OnAfterGetRecord()
            var
                BankAccLedgEntry: Record "Bank Account Ledger Entry";
                GLSetup: Record "General Ledger Setup";
            begin
                Clear(DimensionDescription);
                if GLSetup.get()then;
                DimensionValue.Reset();
                DimensionValue.SetRange("Dimension Code", GLSetup."Global Dimension 1 Code");
                DimensionValue.SetRange(Code, "Global Dimension 1 Code");
                if DimensionValue.FindFirst()then if "Global Dimension 1 Code" = '' then DimensionDescription:="Global Dimension 1 Code"
                    else
                        DimensionDescription:=DimensionValue.Code;
                GLAccName:=FindGLAccName("Source Type", "Entry No.", "Source No.", "G/L Account No.");
                Curr_Code:='';
                IF "G/L Entry".GetCurrencyCode() = '' THEN begin
                    if GLSetup.Get()then;
                    Curr_Code:=GLSetup."LCY Code";
                end
                ELSE
                    Curr_Code:="G/L Entry".GetCurrencyCode();
                if Amount < 0 then begin
                    CrText:=ToLbl;
                    DrText:='';
                end
                else
                begin
                    CrText:='';
                    DrText:=DrLbl;
                end;
                SourceDesc:='';
                if "G/L Entry"."Source Code" <> '' then begin
                    SourceCode.Get("G/L Entry"."Source Code");
                    SourceDesc:=SourceCode.Description;
                end;
                PageLoop:=PageLoop - 1;
                LinesPrinted:=LinesPrinted + 1;
                if(ChequeNo <> '') and (ChequeDate <> 0D)then begin
                    PageLoop:=PageLoop - 1;
                    LinesPrinted:=LinesPrinted + 1;
                end;
                ChequeNo:='';
                ChequeDate:=0D;
                if("Source No." <> '') and ("Source Type" = "Source Type"::"Bank Account")then if BankAccLedgEntry.Get("Entry No.")then begin
                    //ChequeNo := BankAccLedgEntry."Cheque No.";
                    //ChequeDate := BankAccLedgEntry."Cheque Date";
                    end;
                if PostingDate <> "Posting Date" then begin
                    PostingDate:="Posting Date";
                    TotalDebitAmt:=0;
                end;
                if DocumentNo <> "Document No." then begin
                    DocumentNo:="Document No.";
                    TotalDebitAmt:=0;
                end;
                if PostingDate = "Posting Date" then begin
                    InitTextVariable();
                    TotalDebitAmt+="Debit Amount";
                    FormatNoText(NumberText, Abs(TotalDebitAmt), '');
                    PageLoop:=NUMLines;
                    LinesPrinted:=0;
                end;
                if(PrePostingDate <> "Posting Date") or (PreDocumentNo <> "Document No.")then begin
                    DebitAmountTotal:=0;
                    CreditAmountTotal:=0;
                    PrePostingDate:="Posting Date";
                    PreDocumentNo:="Document No.";
                end;
                DebitAmountTotal:=DebitAmountTotal + "Debit Amount";
                CreditAmountTotal:=CreditAmountTotal + "Credit Amount";
            end;
            trigger OnPreDataItem()
            begin
                NUMLines:=13;
                PageLoop:=NUMLines;
                LinesPrinted:=0;
                DebitAmountTotal:=0;
                CreditAmountTotal:=0;
                SetCurrentKey("Document No.", "Posting Date", Amount);
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';

                    field(PrintLineNarration1; PrintLineNarration)
                    {
                        Caption = 'PrintLineNarration';
                        ApplicationArea = Basic, Suite;
                        ToolTip = 'Place a check mark in this field if line narration is to be printed.';
                    }
                }
            }
        }
    }
    trigger OnPreReport()
    begin
        CompanyInformation.Get();
    end;
    var CompanyInformation: Record "Company Information";
    SourceCode: Record "Source Code";
    GLEntry: Record "G/L Entry";
    GLAccName: Text[100];
    SourceDesc: Text[100];
    CrText: Text[2];
    DrText: Text[2];
    NumberText: array[2]of Text[80];
    PageLoop: Integer;
    LinesPrinted: Integer;
    NUMLines: Integer;
    ChequeNo: Code[50];
    ChequeDate: Date;
    OnesText: array[20]of Text[30];
    TensText: array[10]of Text[30];
    ExponentText: array[5]of Text[30];
    PrintLineNarration: Boolean;
    PostingDate: Date;
    TotalDebitAmt: Decimal;
    DocumentNo: Code[20];
    DebitAmountTotal: Decimal;
    CreditAmountTotal: Decimal;
    PrePostingDate: Date;
    PreDocumentNo: Code[50];
    Text16526: Label 'ZERO';
    Text16527: Label 'HUNDRED';
    Text16528: Label 'AND';
    Text16529: Label '%1 results in a written number that is too long.';
    Text16532: Label 'ONE';
    Text16533: Label 'TWO';
    Text16534: Label 'THREE';
    Text16535: Label 'FOUR';
    Text16536: Label 'FIVE';
    Text16537: Label 'SIX';
    Text16538: Label 'SEVEN';
    Text16539: Label 'EIGHT';
    Text16540: Label 'NINE';
    Text16541: Label 'TEN';
    Text16542: Label 'ELEVEN';
    Text16543: Label 'TWELVE';
    Text16544: Label 'THIRTEEN';
    Text16545: Label 'FOURTEEN';
    Text16546: Label 'FIFTEEN';
    Text16547: Label 'SIXTEEN';
    Text16548: Label 'SEVENTEEN';
    Text16549: Label 'EIGHTEEN';
    Text16550: Label 'NINETEEN';
    Text16551: Label 'TWENTY';
    Text16552: Label 'THIRTY';
    Text16553: Label 'FORTY';
    Text16554: Label 'FIFTY';
    Text16555: Label 'SIXTY';
    Text16556: Label 'SEVENTY';
    Text16557: Label 'EIGHTY';
    Text16558: Label 'NINETY';
    Text16559: Label 'THOUSAND';
    Text16560: Label 'MILLION';
    Text16561: Label 'BILLION';
    Text16562: Label 'LAKH';
    Text16563: Label 'CRORE';
    ZeroLbl: Label 'ZERO';
    OnlyLbl: Label 'ONLY';
    DrLbl: Label 'Dr';
    ToLbl: Label 'To';
    RupeesLbl: Label 'RUPEES';
    PaisaOnlyLbl: Label ' PAISA ONLY';
    DatedLbl: Label '  Dated: ';
    RsLbl: Label 'Rs. ';
    ChequeNoLbl: Label 'Cheque No: ';
    DateLbl: Label 'Date: ';
    HundreadLbl: Label 'HUNDRED';
    AndLbl: Label 'AND';
    ExceededStringErr: Label '%1 results in a written number that is too long.', Comment = '%1= AddText';
    OneLbl: Label 'ONE';
    TwoLbl: Label 'TWO';
    ThreeLbl: Label 'THREE';
    FourLbl: Label 'FOUR';
    FiveLbl: Label 'FIVE';
    SixLbl: Label 'SIX';
    SevenLbl: Label 'SEVEN';
    EightLbl: Label 'EIGHT';
    NineLbl: Label 'NINE';
    TenLbl: Label 'TEN';
    ElevenLbl: Label 'ELEVEN';
    TwelveLbl: Label 'TWELVE';
    ThireentLbl: Label 'THIRTEEN';
    FourteenLbl: Label 'FOURTEEN';
    FifteenLbl: Label 'FIFTEEN';
    SixteenLbl: Label 'SIXTEEN';
    SeventeenLbl: Label 'SEVENTEEN';
    EighteenLbl: Label 'EIGHTEEN';
    NinteenLbl: Label 'NINETEEN';
    TwentyLbl: Label 'TWENTY';
    ThirtyLbl: Label 'THIRTY';
    FortyLbl: Label 'FORTY';
    FiftyLbl: Label 'FIFTY';
    SixtyLbl: Label 'SIXTY';
    SeventyLbl: Label 'SEVENTY';
    EightyLbl: Label 'EIGHTY';
    NinetyLbl: Label 'NINETY';
    ThousandLbl: Label 'THOUSAND';
    LakhLbl: Label 'LAKH';
    CroreLbl: Label 'CRORE';
    VoucherNoCaptionLbl: Label 'Voucher No. :';
    CreditAmountCaptionLbl: Label 'Credit Amount';
    DebitAmountCaptionLbl: Label 'Debit Amount';
    ParticularsCaptionLbl: Label 'Particulars';
    AmountInWordsCaptionLbl: Label 'Amount (in words):';
    PreparedByCaptionLbl: Label 'Prepared by:';
    CheckedByCaptionLbl: Label 'Checked by:';
    ApprovedByCaptionLbl: Label 'Approved by:';
    IntegerOccurcesCaptionLbl: Label 'IntegerOccurces';
    NarrationCaptionLbl: Label 'Narration :';
    DimensionValue: Record "Dimension Value";
    DimensionDescription: text[50];
    Curr_Code: Code[10];
    //Salesinvoice: report "Sales Invoice";//Commented_22012025
    procedure FindGLAccName("Source Type": Enum "Gen. Journal Source Type"; "Entry No.": Integer; "Source No.": Code[20]; "G/L Account No.": Code[20]): Text[100]var
        GLAccount: Record "G/L Account";
        Vendor: Record "Vendor";
        CustLedgerEntry: Record "Cust. Ledger Entry";
        Customer: Record Customer;
        BankAccountLedgerEntry: Record "Bank Account Ledger Entry";
        BankAccount: Record "Bank Account";
        VendorLedgerEntry: Record "Vendor Ledger Entry";
        AccName: Text[100];
    begin
        case "Source Type" of "Source Type"::Vendor: if VendorLedgerEntry.Get("Entry No.")then if IsGSTDocument(VendorLedgerEntry."Document Type", VendorLedgerEntry."Document No.")then begin
                    if Vendor.Get("Source No.")then AccName:=Vendor.Name
                    else
                    begin
                        GLAccount.Get("G/L Account No.");
                        AccName:=GLAccount.Name;
                    end;
                end
                else
                begin
                    Vendor.Get("Source No.");
                    AccName:=Vendor.Name;
                end
            else
            begin
                GLAccount.Get("G/L Account No.");
                AccName:=GLAccount.Name;
            end;
        "Source Type"::Customer: if CustLedgerEntry.Get("Entry No.")then if IsGSTDocument(CustLedgerEntry."Document Type", CustLedgerEntry."Document No.")then begin
                    if Customer.Get("Source No.")then AccName:=Customer.Name
                    else
                    begin
                        GLAccount.Get("G/L Account No.");
                        AccName:=GLAccount.Name;
                    end;
                end
                else
                begin
                    Customer.Get("Source No.");
                    AccName:=Customer.Name;
                end
            else
            begin
                GLAccount.Get("G/L Account No.");
                AccName:=GLAccount.Name;
            end;
        "Source Type"::"Bank Account": if BankAccountLedgerEntry.Get("Entry No.")then begin
                BankAccount.Get("Source No.");
                AccName:=BankAccount.Name;
            end
            else
            begin
                GLAccount.Get("G/L Account No.");
                AccName:=GLAccount.Name;
            end
        else
        begin
            GLAccount.Get("G/L Account No.");
            AccName:=GLAccount.Name;
        end;
            GLAccount.Get("G/L Account No.");
            AccName:=GLAccount.Name;
        end;
        exit(AccName);
    end;
    // procedure FormatNoText(var NoText: array[2] of Text[80]; No: Decimal; CurrencyCode: Code[10])
    // var
    //     Currency: Record Currency;
    //     PrintExponent: Boolean;
    //     NoTextIndex: Integer;
    //     TensDec: Integer;
    //     OnesDec: Integer;
    //     Ones: Integer;
    //     Tens: Integer;
    //     Hundreds: Integer;
    //     Exponent: Integer;
    // begin
    //     Clear(NoText);
    //     NoTextIndex := 1;
    //     NoText[1] := '';
    //     if No < 1 then
    //         AddToNoText(NoText, NoTextIndex, PrintExponent, ZeroLbl)
    //     else
    //         for Exponent := 4 DOWNTO 1 do begin
    //             PrintExponent := false;
    //             if No > 99999 then begin
    //                 Ones := No DIV (Power(100, Exponent - 1) * 10);
    //                 Hundreds := 0;
    //             end else begin
    //                 Ones := No DIV Power(1000, Exponent - 1);
    //                 Hundreds := Ones DIV 100;
    //             end;
    //             Tens := (Ones MOD 100) DIV 10;
    //             Ones := Ones MOD 10;
    //             if Hundreds > 0 then begin
    //                 AddToNoText(NoText, NoTextIndex, PrintExponent, OnesText[Hundreds]);
    //                 AddToNoText(NoText, NoTextIndex, PrintExponent, HundreadLbl);
    //             end;
    //             if Tens >= 2 then begin
    //                 AddToNoText(NoText, NoTextIndex, PrintExponent, TensText[Tens]);
    //                 if Ones > 0 then
    //                     AddToNoText(NoText, NoTextIndex, PrintExponent, OnesText[Ones]);
    //             end else
    //                 if (Tens * 10 + Ones) > 0 then
    //                     AddToNoText(NoText, NoTextIndex, PrintExponent, OnesText[Tens * 10 + Ones]);
    //             if PrintExponent and (Exponent > 1) then
    //                 AddToNoText(NoText, NoTextIndex, PrintExponent, ExponentText[Exponent]);
    //             if No > 99999 then
    //                 No := No - (Hundreds * 100 + Tens * 10 + Ones) * Power(100, Exponent - 1) * 10
    //             else
    //                 No := No - (Hundreds * 100 + Tens * 10 + Ones) * Power(1000, Exponent - 1);
    //         end;
    //     if CurrencyCode <> '' then begin
    //         Currency.Get(CurrencyCode);
    //         AddToNoText(NoText, NoTextIndex, PrintExponent, ' ');
    //     end else
    //         AddToNoText(NoText, NoTextIndex, PrintExponent, RupeesLbl);
    //     AddToNoText(NoText, NoTextIndex, PrintExponent, AndLbl);
    //     TensDec := ((No * 100) MOD 100) DIV 10;
    //     OnesDec := (No * 100) MOD 10;
    //     if TensDec >= 2 then begin
    //         AddToNoText(NoText, NoTextIndex, PrintExponent, TensText[TensDec]);
    //         if OnesDec > 0 then
    //             AddToNoText(NoText, NoTextIndex, PrintExponent, OnesText[OnesDec]);
    //     end else
    //         if (TensDec * 10 + OnesDec) > 0 then
    //             AddToNoText(NoText, NoTextIndex, PrintExponent, OnesText[TensDec * 10 + OnesDec])
    //         else
    //             AddToNoText(NoText, NoTextIndex, PrintExponent, ZeroLbl);
    //     if (CurrencyCode <> '') then
    //         AddToNoText(NoText, NoTextIndex, PrintExponent, OnlyLbl)
    //     else
    //         AddToNoText(NoText, NoTextIndex, PrintExponent, PaisaOnlyLbl);
    // end;
    // procedure InitTextVariable()
    // begin
    //     OnesText[1] := OneLbl;
    //     OnesText[2] := TwoLbl;
    //     OnesText[3] := ThreeLbl;
    //     OnesText[4] := FourLbl;
    //     OnesText[5] := FiveLbl;
    //     OnesText[6] := SixLbl;
    //     OnesText[7] := SevenLbl;
    //     OnesText[8] := EightLbl;
    //     OnesText[9] := NineLbl;
    //     OnesText[10] := TenLbl;
    //     OnesText[11] := ElevenLbl;
    //     OnesText[12] := TwelveLbl;
    //     OnesText[13] := ThireentLbl;
    //     OnesText[14] := FourteenLbl;
    //     OnesText[15] := FifteenLbl;
    //     OnesText[16] := SixteenLbl;
    //     OnesText[17] := SeventeenLbl;
    //     OnesText[18] := EighteenLbl;
    //     OnesText[19] := NinteenLbl;
    //     TensText[1] := '';
    //     TensText[2] := TwentyLbl;
    //     TensText[3] := ThirtyLbl;
    //     TensText[4] := FortyLbl;
    //     TensText[5] := FiftyLbl;
    //     TensText[6] := SixtyLbl;
    //     TensText[7] := SeventyLbl;
    //     TensText[8] := EightyLbl;
    //     TensText[9] := NinetyLbl;
    //     ExponentText[1] := '';
    //     ExponentText[2] := ThousandLbl;
    //     ExponentText[3] := LakhLbl;
    //     ExponentText[4] := CroreLbl;
    // end;
    // local procedure AddToNoText(
    //     var NoText: array[2] of Text[80];
    //     var NoTextIndex: Integer;
    //     var PrintExponent: Boolean;
    //     AddText: Text[30])
    // begin
    //     PrintExponent := true;
    //     while StrLen(NoText[NoTextIndex] + ' ' + AddText) > MaxStrLen(NoText[1]) do begin
    //         NoTextIndex := NoTextIndex + 1;
    //         if NoTextIndex > ArrayLen(NoText) then
    //             Error(exceededStringErr, AddText);
    //     end;
    //     NoText[NoTextIndex] := DelChr(NoText[NoTextIndex] + ' ' + AddText, '<');
    // end;
    procedure FormatNoText(var NoText: array[2]of Text[80]; No: Decimal; CurrencyCode: Code[10])
    var
        PrintExponent: Boolean;
        Ones: Integer;
        Tens: Integer;
        Hundreds: Integer;
        Exponent: Integer;
        NoTextIndex: Integer;
        Currency: Record Currency;
        TensDec: Integer;
        OnesDec: Integer;
    begin
        CLEAR(NoText);
        NoTextIndex:=1;
        NoText[1]:='';
        IF No < 1 THEN AddToNoText(NoText, NoTextIndex, PrintExponent, Text16526)
        ELSE
        BEGIN
            FOR Exponent:=4 DOWNTO 1 DO BEGIN
                PrintExponent:=FALSE;
                IF No > 99999 THEN BEGIN
                    Ones:=No DIV (POWER(100, Exponent - 1) * 10);
                    Hundreds:=0;
                END
                ELSE
                BEGIN
                    Ones:=No DIV POWER(1000, Exponent - 1);
                    Hundreds:=Ones DIV 100;
                END;
                Tens:=(Ones MOD 100) DIV 10;
                Ones:=Ones MOD 10;
                IF Hundreds > 0 THEN BEGIN
                    AddToNoText(NoText, NoTextIndex, PrintExponent, OnesText[Hundreds]);
                    AddToNoText(NoText, NoTextIndex, PrintExponent, Text16527);
                END;
                IF Tens >= 2 THEN BEGIN
                    AddToNoText(NoText, NoTextIndex, PrintExponent, TensText[Tens]);
                    IF Ones > 0 THEN AddToNoText(NoText, NoTextIndex, PrintExponent, OnesText[Ones]);
                END
                ELSE IF(Tens * 10 + Ones) > 0 THEN AddToNoText(NoText, NoTextIndex, PrintExponent, OnesText[Tens * 10 + Ones]);
                IF PrintExponent AND (Exponent > 1)THEN AddToNoText(NoText, NoTextIndex, PrintExponent, ExponentText[Exponent]);
                IF No > 99999 THEN No:=No - (Hundreds * 100 + Tens * 10 + Ones) * POWER(100, Exponent - 1) * 10
                ELSE
                    No:=No - (Hundreds * 100 + Tens * 10 + Ones) * POWER(1000, Exponent - 1);
            END;
        END;
        IF CurrencyCode <> '' THEN BEGIN
            Currency.GET(CurrencyCode);
            AddToNoText(NoText, NoTextIndex, PrintExponent, FORMAT(Currency."Currency Numeric Description"));
        END
        ELSE
            AddToNoText(NoText, NoTextIndex, PrintExponent, 'SAUDI RIYAL');
        AddToNoText(NoText, NoTextIndex, PrintExponent, Text16528);
        TensDec:=((No * 100) MOD 100) DIV 10;
        OnesDec:=(No * 100) MOD 10;
        IF TensDec >= 2 THEN BEGIN
            AddToNoText(NoText, NoTextIndex, PrintExponent, TensText[TensDec]);
            IF OnesDec > 0 THEN AddToNoText(NoText, NoTextIndex, PrintExponent, OnesText[OnesDec]);
        END
        ELSE IF(TensDec * 10 + OnesDec) > 0 THEN AddToNoText(NoText, NoTextIndex, PrintExponent, OnesText[TensDec * 10 + OnesDec])
            ELSE
                AddToNoText(NoText, NoTextIndex, PrintExponent, Text16526);
        IF(CurrencyCode <> '')THEN AddToNoText(NoText, NoTextIndex, PrintExponent, FORMAT(Currency."Currency Decimal Description") + ' ONLY')
        ELSE
            AddToNoText(NoText, NoTextIndex, PrintExponent, ' HALALA ONLY');
    end;
    local procedure AddToNoText(var NoText: array[2]of Text[80]; var NoTextIndex: Integer; var PrintExponent: Boolean; AddText: Text[30])
    begin
        PrintExponent:=TRUE;
        WHILE STRLEN(NoText[NoTextIndex] + ' ' + AddText) > MAXSTRLEN(NoText[1])DO BEGIN
            NoTextIndex:=NoTextIndex + 1;
            IF NoTextIndex > ARRAYLEN(NoText)THEN ERROR(Text16529, AddText);
        END;
        NoText[NoTextIndex]:=DELCHR(NoText[NoTextIndex] + ' ' + AddText, '<');
    end;
    procedure InitTextVariable()
    begin
        OnesText[1]:=Text16532;
        OnesText[2]:=Text16533;
        OnesText[3]:=Text16534;
        OnesText[4]:=Text16535;
        OnesText[5]:=Text16536;
        OnesText[6]:=Text16537;
        OnesText[7]:=Text16538;
        OnesText[8]:=Text16539;
        OnesText[9]:=Text16540;
        OnesText[10]:=Text16541;
        OnesText[11]:=Text16542;
        OnesText[12]:=Text16543;
        OnesText[13]:=Text16544;
        OnesText[14]:=Text16545;
        OnesText[15]:=Text16546;
        OnesText[16]:=Text16547;
        OnesText[17]:=Text16548;
        OnesText[18]:=Text16549;
        OnesText[19]:=Text16550;
        TensText[1]:='';
        TensText[2]:=Text16551;
        TensText[3]:=Text16552;
        TensText[4]:=Text16553;
        TensText[5]:=Text16554;
        TensText[6]:=Text16555;
        TensText[7]:=Text16556;
        TensText[8]:=Text16557;
        TensText[9]:=Text16558;
        ExponentText[1]:='';
        ExponentText[2]:=Text16559;
        ExponentText[3]:=Text16562;
        ExponentText[4]:=Text16563;
    end;
    local procedure IsGSTDocument(DocumentType: Enum "Gen. Journal Document Type"; DocumentNo: Code[20]): Boolean var
    // DetailedGSTLedgerEntry: Record "Detailed GST Ledger Entry";
    begin
        //DetailedGSTLedgerEntry.SetRange("Document No.", DocumentNo);
        //if DetailedGSTLedgerEntry.FindFirst() then
        //  exit(true);
        //DetailedGSTLedgerEntry.SetRange("Document No.");
        //DetailedGSTLedgerEntry.SetRange("Entry Type", DetailedGSTLedgerEntry."Entry Type"::Application);
        //DetailedGSTLedgerEntry.SetRange("Application Doc. Type", GetApplicationDocType(DocumentType));
        //DetailedGSTLedgerEntry.SetRange("Application Doc. No", DocumentNo);
        //if not DetailedGSTLedgerEntry.IsEmpty then
        //  exit(true);
        exit(false);
    end;
    local procedure GetApplicationDocType(DocumentType: Enum "Gen. Journal Document Type"): Enum "Application Doc Type Ext" var
        ApplicationDocType: Enum "Application Doc Type Ext";
    begin
        case DocumentType of DocumentType::Invoice: exit(ApplicationDocType::Invoice);
        DocumentType::"Credit Memo": exit(ApplicationDocType::"Credit Memo");
        DocumentType::"Finance Charge Memo": exit(ApplicationDocType::"Finance Charge Memo");
        DocumentType::Refund: exit(ApplicationDocType::Refund);
        DocumentType::Payment: exit(ApplicationDocType::Payment);
        //DocumentType::" ":
        //  exit(ApplicationDocType::" ")
        end;
    end;
}
