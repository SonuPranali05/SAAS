report 50103 Purchase_Credit_Memo_Ext
{
    ApplicationArea = All;
    Caption = 'Purchase Credit Memo Report';
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'src\layouts\PurchaseCreditMemo.rdl';

    dataset
    {
        dataitem(PurchCrMemoHdr; "Purch. Cr. Memo Hdr.")
        {
            RequestFilterFields = "No.";

            column(CompanyLogo; RecCompanyInformation.Picture)
            {
            }
            column(CompanyName; RecCompanyInformation.Name)
            {
            }
            column(VendorName; "Buy-from Vendor Name")
            {
            }
            column(VendorVAT; "VAT Registration No.")
            {
            }
            column(VendorCode; "Buy-from Vendor No.")
            {
            }
            column(CreditMemo; "No.")
            {
            }
            column(CreditMemoDate; "Posting Date")
            {
            }
            column(ShiptoCode; "Order Address Code")
            {
            }
            column(CostCenter; "Shortcut Dimension 1 Code")
            {
            }
            column(CompanyVATRegNo; RecCompanyInformation."VAT Registration No.")
            {
            }
            column(varCurrencyCode; varCurrencyCode)
            {
            }
            column(varVendorPhoneNo; varVendorPhoneNo)
            {
            }
            // column(varCompanyPhoneNo; varCompanyPhoneNo)
            // { }
            column(varCompanyAddress; varCompanyAddress)
            {
            }
            column(varCompanyAddress2; varCompanyAddress2)
            {
            }
            column(varCompanyCity; varCompanyCity)
            {
            }
            column(varCompanyCountry; varCompanyCountry)
            {
            }
            column(varCompanyPostCode; varCompanyPostCode)
            {
            }
            column(varCompanyContactNo; varCompanyContactNo)
            {
            }
            column(varCompanyContactName; varCompanyContactName)
            {
            }
            column(var_Billing_Address; var_Billing_Address)
            {
            }
            column(var_Shipping_Address; var_Shipping_Address)
            {
            }
            column(varInvoiceReferanceNo; varInvoiceReferanceNo)
            {
            }
            column(varInvoiceDocumentDate; varInvoiceDocumentDate)
            {
            }
            column(Currency_Code; varCurrencyCode)
            {
            }
            column(RsNumberText1NumberText2;'*** ' + NumberText[1] + ' ' + NumberText[2] + ' ***')
            {
            }
            dataitem(PurchCrMemoLine; "Purch. Cr. Memo Line")
            {
                DataItemLink = "Document No."=FIELD("No.");

                //DataItemTableView = where (Type = ()"G/L Account","Item"));
                // SORTING("Document No.", "Line No.");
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
                column(UnitPriceSAR; "Direct Unit Cost")
                {
                }
                column(varItemName; varItemName)
                {
                }
                column(varVAT; varVAT)
                {
                }
                column(Total; Total)
                {
                }
                trigger OnAfterGetRecord()
                begin
                    If not(PurchCrMemoLine.Type = PurchCrMemoLine.Type::" ")then begin
                        varItemName:=Description + ' ' + "Description 2";
                        //varUnitPriceSAR := Format("Direct Unit Cost") + ' ' + varCurrencyCode;
                        varVAT:="Line Amount" * "VAT %" / 100;
                        Total+="Amount Including VAT";
                        InitTextVariable;
                        FormatNoText(NumberText, Total, '');
                    end
                    else
                        CurrReport.Skip();
                end;
            }
            trigger OnAfterGetRecord()
            var
                RecGeneralLedgerSetup: Record "General Ledger Setup";
                RecVendor: Record Vendor;
                RecLocation: Record Location;
                RecPurchInvHeader: Record "Purch. Inv. Header";
            begin
                If RecCounty.Get("Ship-to Country/Region Code")then;
                If RecCountyBuy.Get("Buy-from Country/Region Code")then;
                if "Currency Code" = '' then begin
                    RecGeneralLedgerSetup.Get();
                    varCurrencyCode:=RecGeneralLedgerSetup."LCY Code";
                end
                else
                    varCurrencyCode:="Currency Code";
                // If RecCurrency.get(varCurrencyCode) then;
                RecVendor.Reset();
                If RecVendor.Get("Buy-from Vendor No.")then varVendorPhoneNo:=RecVendor."Phone No.";
                // If "Ship-to Name" = RecCompanyInformation.Name then
                //     varCompanyPhoneNo := RecCompanyInformation."Phone No."
                // else
                //     If "Location Code" <> '' then begin
                //         RecLocation.Reset();
                //         RecLocation.Get("Location Code");
                //         varCompanyPhoneNo := RecLocation."Phone No.";
                //     end else
                //         varCompanyPhoneNo := '';
                If RecPurchInvHeader.Get("Applies-to Doc. No.")then begin
                    varInvoiceReferanceNo:=RecPurchInvHeader."Vendor Invoice No.";
                    varInvoiceDocumentDate:=RecPurchInvHeader."Document Date";
                end;
                var_Billing_Address:="Buy-from Address" + ', ' + "Buy-from Address 2" + ', ' + "Buy-from City" + ', ' + "Buy-from Country/Region Code" + ', ' + '-' + "Buy-from Post Code" + ', ' + "Buy-from Contact" + ', ' + varVendorPhoneNo;
                // If "Ship-to Code" = '' then
                //     var_Shipping_Address := var_Billing_Address
                // else begin
                //     RecShipAddress.Reset();
                //     RecShipAddress.SetRange(Code, "Ship-to Code");
                //     If RecShipAddress.FindFirst()
                //  then
                //         var_Shipping_Address := RecShipAddress.Address +', '+ RecShipAddress."Address 2" +', '+ RecShipAddress.City+', ' + RecShipAddress."Country/Region Code" +', '+ RecShipAddress."Post Code";
                // end;
                var_Shipping_Address:="Ship-to Address" + ', ' + "Ship-to Address 2" + ', ' + "Ship-to City" + ', ' + "Ship-to Country/Region Code" + ', ' + '-' + "Ship-to Post Code";
                RecLocation.Reset();
                If RecLocation.Get("Location Code")then begin
                    varCompanyAddress:=RecLocation.Address;
                    varCompanyAddress2:=RecLocation."Address 2";
                    varCompanyCity:=RecLocation.City;
                    varCompanyCountry:=RecLocation."Country/Region Code";
                    If RecCountyComp.Get(RecLocation."Country/Region Code")then varCompanyCountry:=RecCountyComp.Name;
                    varCompanyPostCode:='-' + RecLocation."Post Code";
                    varCompanyContactName:=RecLocation.Contact;
                    varCompanyContactNo:=RecLocation."Phone No.";
                end
                else
                begin
                    varCompanyAddress:=RecCompanyInformation.Address;
                    varCompanyAddress2:=RecCompanyInformation."Address 2";
                    varCompanyCity:=RecCompanyInformation.City;
                    varCompanyCountry:=RecCompanyInformation."Country/Region Code";
                    If RecCountyComp.Get(RecLocation."Country/Region Code")then varCompanyCountry:=RecCountyComp.Name;
                    varCompanyPostCode:='-' + RecCompanyInformation."Post Code";
                    varCompanyContactName:=RecCompanyInformation."Contact Person";
                    varCompanyContactNo:=RecCompanyInformation."Phone No.";
                end;
            end;
        }
    }
    trigger OnInitReport()
    var
    begin
        Clear(var_Billing_Address);
        Clear(var_Shipping_Address);
        Clear(varCompanyAddress);
        Clear(varCompanyAddress2);
        Clear(varCompanyCity);
        Clear(varCompanyCountry);
        Clear(varCompanyPostCode);
        Clear(varCompanyContactName);
        Clear(varCompanyContactNo);
        Clear(varCurrencyCode);
        Clear(varVendorPhoneNo);
        Clear(varItemName);
        Clear(varUnitPriceSAR);
        Clear(varVAT);
        Clear(Total);
        //Clear(varCompanyPhoneNo);
        RecCompanyInformation.SetAutoCalcFields(Picture);
        RecCompanyInformation.Get();
    end;
    var RecCounty: Record "Country/Region";
    RecCountyBuy: Record "Country/Region";
    RecCountyComp: Record "Country/Region";
    RecCurrency: Record Currency;
    var_Billing_Address: Text;
    var_Shipping_Address: Text;
    RecCompanyInformation: Record "Company Information";
    varCurrencyCode: Code[10];
    varVendorPhoneNo: Text[30];
    varItemName: Text;
    varUnitPriceSAR: Text;
    varVAT: Decimal;
    Total: Decimal;
    varInvoiceDocumentDate: Date;
    varInvoiceReferanceNo: Code[35];
    varCompanyAddress: Text[100];
    varCompanyAddress2: Text[50];
    varCompanyCity: Text[30];
    varCompanyCountry: Text[50];
    varCompanyPostCode: code[20];
    varCompanyContactName: Text[100];
    varCompanyContactNo: Text[30];
    // varCompanyPhoneNo: Text[30];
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
