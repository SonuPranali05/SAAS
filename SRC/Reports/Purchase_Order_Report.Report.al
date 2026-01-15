report 50101 Purchase_Order_Report
{
    DefaultLayout = RDLC;
    RDLCLayout = 'src\layouts\PurchaseOrder.rdl';
    //ApplicationArea = All;
    Caption = 'Purchase Order Report';
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem(PurchaseHeader; "Purchase Header")
        {
            RequestFilterFields = "No.";

            column(CompanyLogo; RecCompanyInformation.Picture)
            {
            }
            column(CompanyName; RecCompanyInformation.Name)
            {
            }
            column(CompanyAddress; "Ship-to Address")
            {
            }
            column(CompanyAddress2; "Ship-to Address 2")
            {
            }
            column(CompanyCity; "Ship-to City")
            {
            }
            column(CompanyCountry; RecCounty.Name)
            {
            }
            column(CompanyPostCode; "Ship-to Post Code")
            {
            }
            column(CompanyContactName; "Ship-to Contact")
            {
            }
            column(CompanyVATRegnNo; RecCompanyInformation."VAT Registration No.")
            {
            }
            column(CostCentre; "Shortcut Dimension 1 Code")
            {
            }
            column(PurchaseOrder_Date; "Order Date")
            {
            }
            column(PurchaseOrderNumber; "No.")
            {
            }
            column(VendorName; "Buy-from Vendor Name")
            {
            }
            column(VendorVAT; "VAT Registration No.")
            {
            }
            column(VendorCurrency; "Currency Code")
            {
            }
            column(ExpectedDeliveryDate; "Expected Receipt Date")
            {
            }
            column(PaymentTerms; PaymentCode)
            {
            }
            column(VendorAddress; "Buy-from Address")
            {
            }
            column(VendorAddress2; "Buy-from Address 2")
            {
            }
            column(VendorCity; "Buy-from City")
            {
            }
            column(VendorCountry; "Buy-from Country/Region Code")
            {
            }
            column(VendorPostCode;'-' + "Buy-from Post Code")
            {
            }
            column(VendorContactName; "Buy-from Contact")
            {
            }
            column(varCurrencyCode; varCurrencyCode)
            {
            }
            column(varVendorPhoneNo; varVendorPhoneNo)
            {
            }
            column(varCompanyPhoneNo; varCompanyPhoneNo)
            {
            }
            column(RsNumberText1NumberText2;'*** ' + NumberText[1] + ' ' + NumberText[2] + ' ***')
            {
            }
            dataitem("PurchaseLine"; "Purchase Line")
            {
                DataItemLink = "Document No."=FIELD("No.");
                DataItemTableView = SORTING("Document No.", "Line No.");

                column(Item; "No.")
                {
                }
                column(OrderQuantity; Quantity)
                {
                }
                column(Unit; "Unit of Measure Code")
                {
                }
                column(AmountExclVAT; "Line Amount")
                {
                }
                column(AmountIncludingVAT; "Amount Including VAT")
                {
                }
                column(varItemName; varItemName)
                {
                }
                column(Direct_Unit_Cost; "Direct Unit Cost")
                {
                }
                column(varVAT; varVAT)
                {
                }
                column(Total; Total)
                {
                }
                column(Currency_Code; varCurrencyCode)
                {
                }
                trigger OnAfterGetRecord()
                begin
                    if PurchaseLine.Type = PurchaseLine.Type::" " then CurrReport.skip
                    else
                    begin
                        varItemName:=Description + ' ' + "Description 2";
                        varUnitPriceSAR:=Format("Direct Unit Cost") + ' ' + varCurrencyCode;
                        varVAT:="Line Amount" * "VAT %" / 100;
                        Total+="Amount Including VAT";
                        InitTextVariable;
                        FormatNoText(NumberText, Total, '');
                    end;
                end;
            }
            trigger OnAfterGetRecord()
            var
                RecGeneralLedgerSetup: Record "General Ledger Setup";
                RecVendor: Record Vendor;
                RecLocation: Record Location;
                RecPaymentTerms: Record "Payment Terms";
            begin
                If RecCounty.Get("Ship-to Country/Region Code")then;
                //PurchaseHeader.CalcFields("Shortcut Dimension 1 Code");
                if "Currency Code" = '' then begin
                    RecGeneralLedgerSetup.Get();
                    varCurrencyCode:=RecGeneralLedgerSetup."LCY Code";
                end
                else
                    varCurrencyCode:="Currency Code";
                //If RecCurrency.get(varCurrencyCode) then;
                If RecPaymentTerms.get("Payment Terms Code")then PaymentCode:=RecPaymentTerms.Description;
                RecVendor.Reset();
                If RecVendor.Get(PurchaseHeader."Buy-from Vendor No.")then varVendorPhoneNo:=RecVendor."Phone No.";
                varVendorAddress:="Buy-from Address" + ', ' + "Buy-from Address 2" + ', ' + "Buy-from City" + ', ' + RecCounty.Name + ', ' + '-' + "Buy-from Post Code" + ', ' + "Buy-from Contact";
                If "Ship-to Name" = RecCompanyInformation.Name then varCompanyPhoneNo:=RecCompanyInformation."Phone No."
                else If "Location Code" <> '' then begin
                        RecLocation.Reset();
                        RecLocation.Get("Location Code");
                        varCompanyPhoneNo:=RecLocation."Phone No.";
                    end
                    else
                        varCompanyPhoneNo:='';
            end;
        }
    }
    trigger OnInitReport()
    var
    begin
        Clear(varCurrencyCode);
        Clear(varVendorPhoneNo);
        Clear(varItemName);
        Clear(varUnitPriceSAR);
        Clear(varVAT);
        Clear(Total);
        Clear(varVendorAddress);
        Clear(varCompanyPhoneNo);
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
    var RecCurrency: Record Currency;
    RecCompanyInformation: Record "Company Information";
    RecCounty: Record "Country/Region";
    varCurrencyCode: Code[10];
    varVendorPhoneNo: Text[30];
    varItemName: Text;
    varUnitPriceSAR: Text;
    varVAT: Decimal;
    Total: Decimal;
    varCompanyPhoneNo: Text[30];
    PaymentCode: Text[100];
    varVendorAddress: Text;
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
            //AddToNoText(NoText, NoTextIndex, PrintExponent, ' ONLY');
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
