report 50102 "Journal Voucher"
{
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = 'src\layouts\JournalVoucher.rdl';
    //ApplicationArea = All;
    Caption = 'Journal Voucher Report';
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem(GLEntry; "G/L Entry")
        {
            RequestFilterFields = "Document No.";

            column(CompanyLogo; RecCompanyInformation.Picture)
            {
            }
            column(Posting_Date; "Posting Date")
            {
            }
            column(Document_No_; "Document No.")
            {
            }
            column(CostCentre; "Global Dimension 1 Code")
            {
            }
            column(GLAccountNo; "G/L Account No.")
            {
            }
            column(GLAccountName; "G/L Account Name")
            {
            }
            column(Debit_Amount; "Debit Amount")
            {
            }
            column(Credit_Amount; "Credit Amount")
            {
            }
            column(Description; GLEntry.Comment)
            {
            }
            column(TotalCredit; TotalCredit)
            {
            }
            column(TotalDebit; TotalDebit)
            {
            }
            column(RsNumberText1NumberText2;'*** ' + NumberText[1] + ' ' + NumberText[2] + '***')
            {
            }
            column(UserName; UserName."Full Name")
            {
            }
            column(SubLedgerEntryNo; SubLedgerEntryNo)
            {
            }
            column(SubLedgerName; SubLedgerName)
            {
            }
            trigger OnAfterGetRecord()
            var
                RecGeneralLedEntry: Record "G/L Entry";
            begin
                Clear(SubLedgerEntryNo);
                Clear(SubLedgerName);
                UserName.Reset();
                UserName.SetRange("User Name", "User ID");
                IF UserName.FindFirst()then;
                RecGeneralLedEntry.setrange("Document No.", GLEntry."Document No.");
                If RecGeneralLedEntry.FindSet()then begin
                    repeat TotalCredit:=TotalCredit + RecGeneralLedEntry."Credit Amount";
                        TotalDebit:=TotalDebit + RecGeneralLedEntry."Debit Amount";
                    until RecGeneralLedEntry.Next() = 0;
                end;
                InitTextVariable;
                FormatNoText(NumberText, TotalCredit, '');
                //To check SubLedger Name and SubLedger No
                RecCustomerLedEntry.Reset();
                RecCustomerLedEntry.SetRange(RecCustomerLedEntry."Document No.", GLEntry."Document No.");
                RecCustomerLedEntry.SetRange(RecCustomerLedEntry."Entry No.", GLEntry."Entry No.");
                //RecCustomerLedEntry.SetRange(RecCustomerLedEntry."Posting Date", GLEntry."Posting Date");
                If RecCustomerLedEntry.FindFirst()then begin
                    SubLedgerEntryNo:=RecCustomerLedEntry."Customer No.";
                    If RecCustomer.Get(RecCustomerLedEntry."Customer No.")then begin
                        SubLedgerName:=RecCustomer.Name + ' ' + RecCustomer."Name 2";
                    // GLEntry.Modify();
                    end;
                end
                else
                begin
                    RecVendorLedEntry.Reset();
                    RecVendorLedEntry.SetRange(RecVendorLedEntry."Document No.", GLEntry."Document No.");
                    RecVendorLedEntry.SetRange(RecVendorLedEntry."Entry No.", GLEntry."Entry No.");
                    //RecVendorLedEntry.SetRange(RecVendorLedEntry."Posting Date", GLEntry2."Posting Date");
                    If RecVendorLedEntry.FindFirst()then begin
                        SubLedgerEntryNo:=RecVendorLedEntry."Vendor No.";
                        If RecVendor.Get(RecVendorLedEntry."Vendor No.")then begin
                            SubLedgerName:=RecVendor.Name + ' ' + RecVendor."Name 2";
                        //GLEntry.Modify();
                        end;
                    end
                    else
                    begin
                        RecEmployeeLedEntry.Reset();
                        RecEmployeeLedEntry.SetRange(RecEmployeeLedEntry."Document No.", GLEntry."Document No.");
                        //RecEmployeeLedEntry.SetRange(RecEmployeeLedEntry."Posting Date", GLEntry2."Posting Date");
                        RecEmployeeLedEntry.SetRange(RecEmployeeLedEntry."Entry No.", GLEntry."Entry No.");
                        If RecEmployeeLedEntry.FindFirst()then begin
                            SubLedgerEntryNo:=RecEmployeeLedEntry."Employee No.";
                            If RecEmployee.Get(RecEmployeeLedEntry."Employee No.")then begin
                                SubLedgerName:=RecEmployee."First Name" + ' ' + RecEmployee."Middle Name" + ' ' + RecEmployee."Last Name";
                            //GLEntry.Modify();
                            end;
                        end
                        else
                        begin
                            RecBankLedEntry.Reset();
                            RecBankLedEntry.SetRange(RecBankLedEntry."Document No.", GLEntry."Document No.");
                            RecBankLedEntry.SetRange(RecBankLedEntry."Entry No.", GLEntry."Entry No.");
                            //RecEmployeeLedEntry.SetRange(RecEmployeeLedEntry."Posting Date", GLEntry2."Posting Date");
                            If RecBankLedEntry.FindFirst()then begin
                                SubLedgerEntryNo:=RecBankLedEntry."Bank Account No.";
                                If RecBankAccount.Get(RecBankLedEntry."Bank Account No.")then SubLedgerName:=RecBankAccount.Name + ' ' + RecBankAccount."Name 2";
                            //GLEntry.Modify();
                            end
                            else
                            begin
                                RecFixedAssetLedEntry.Reset();
                                //  RecFixedAssetLedEntry.Validate(RecFixedAssetLedEntry."Entry No.");
                                RecFixedAssetLedEntry.SetRange(RecFixedAssetLedEntry."Document No.", GLEntry."Document No.");
                                RecFixedAssetLedEntry.SetRange(RecFixedAssetLedEntry."G/L Entry No.", GLEntry."Entry No.");
                                //RecEmployeeLedEntry.SetRange(RecEmployeeLedEntry."Posting Date", GLEntry2."Posting Date");
                                If RecFixedAssetLedEntry.FindFirst()then begin
                                    SubLedgerEntryNo:=RecFixedAssetLedEntry."FA No.";
                                    If RecFixedAssit.Get(RecFixedAssetLedEntry."FA No.")then SubLedgerName:=RecFixedAssit.Description;
                                //GLEntry.Modify();
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        }
    }
    trigger OnInitReport()
    var
    begin
        Clear(TotalCredit);
        Clear(TotalDebit);
        RecCompanyInformation.SetAutoCalcFields(Picture);
        RecCompanyInformation.Get();
    end;
    // requestpage
    // {
    //     layout
    //     {
    //         area(content)
    //         {
    //             group(GroupName)
    //             {
    //             }
    //         }
    //     }
    //     actions
    //     {
    //         area(processing)
    //         {
    //         }
    //     }
    // }
    var RecFixedAssit: Record "Fixed Asset";
    RecFixedAssetLedEntry: Record "FA Ledger Entry";
    RecBankLedEntry: Record "Bank Account Ledger Entry";
    RecBankAccount: Record "Bank Account";
    RecEmployeeLedEntry: Record "Employee Ledger Entry";
    RecEmployee: Record Employee;
    RecVendorLedEntry: Record "Vendor Ledger Entry";
    RecVendor: Record Vendor;
    SubLedgerEntryNo: Code[20];
    SubLedgerName: Text[100];
    RecCustomerLedEntry: Record "Cust. Ledger Entry";
    RecCustomer: Record Customer;
    UserName: Record User;
    RecCompanyInformation: Record "Company Information";
    TotalCredit: Decimal;
    TotalDebit: Decimal;
    NumberText: array[2]of Text[80];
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
    OnesText: array[20]of Text[30];
    TensText: array[10]of Text[30];
    ExponentText: array[5]of Text[30];
    AmountInWordss: array[2]of Text[80];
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
            AddToNoText(NoText, NoTextIndex, PrintExponent, FORMAT(Currency.Description));
        END
        ELSE
            AddToNoText(NoText, NoTextIndex, PrintExponent, '');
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
        IF(CurrencyCode <> '')THEN AddToNoText(NoText, NoTextIndex, PrintExponent, FORMAT(Currency.Description) + ' ONLY')
        ELSE
            AddToNoText(NoText, NoTextIndex, PrintExponent, ' ONLY');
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
}
