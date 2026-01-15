report 50105 Sales_Credit_Memo
{
    DefaultLayout = RDLC;
    RDLCLayout = 'src\layouts\SalesCreditMemo.rdl';
    ApplicationArea = All;
    Caption = 'Sales_Credit_Memo';
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem("Sales Cr.Memo Header"; "Sales Cr.Memo Header")
        {
            RequestFilterFields = "No.";

            column(CompanyLogo; RecCompanyInformation.Picture)
            {
            }
            column(CompanyName; RecCompanyInformation.Name)
            {
            }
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
            column(varCompanyContactName; varCompanyContactName)
            {
            }
            column(varCompanyContactNo; varCompanyContactNo)
            {
            }
            column(CompanyVATRegnNo; RecCompanyInformation."VAT Registration No.")
            {
            }
            column(CustomerName; "Bill-to Name")
            {
            }
            column(CustomerVAT; "VAT Registration No.")
            {
            }
            column(Invoicereference; varInvoiceReferanceNo)
            {
            }
            column(InvoiceReferenceDate; varInvoiceDocumentDate)
            {
            }
            column(CustomerCode; "Sell-to Customer No.")
            {
            }
            column(CreditMemo; "No.")
            {
            }
            column(CreditMemoDate; "Posting Date")
            {
            }
            column(var_Billing_Address; var_Billing_Address)
            {
            }
            column(ShipToCode; "Ship-to Code")
            {
            }
            column(var_Shipping_Address; var_Shipping_Address)
            {
            }
            column(CostCentre; "Shortcut Dimension 1 Code")
            {
            }
            column(Currency_Code; varCurrencyCode)
            {
            }
            column(varCurrencyCode; varCurrencyCode)
            {
            }
            column(RsNumberText1NumberText2;'*** ' + NumberText[1] + ' ' + NumberText[2] + ' ***')
            {
            }
            dataitem("Sales Cr.Memo Line"; "Sales Cr.Memo Line")
            {
                DataItemLink = "Document No."=field("No.");

                column(item; "No.")
                {
                }
                column(ItemName; var_Description)
                {
                }
                column(OrderQuantity; Quantity)
                {
                }
                column(Unit; "Unit of Measure Code")
                {
                }
                column(UnitPrice; "Unit Price")
                {
                }
                column(AmountExclVAT; "Line Amount")
                {
                }
                column(VAT; varVAT)
                {
                }
                column(AmountInclVAT; "Amount Including VAT")
                {
                }
                trigger OnAfterGetRecord()
                var
                begin
                    if "Sales Cr.Memo Line".Type = "Sales Cr.Memo Line".Type::" " then CurrReport.Skip
                    else
                    begin
                        varVAT:=("Sales Cr.Memo Line"."Line Amount" * "Sales Cr.Memo Line"."VAT %") / 100;
                        var_Description:="Sales Cr.Memo Line".Description + '' + "Sales Cr.Memo Line"."Description 2";
                        Total+="Amount Including VAT";
                        InitTextVariable;
                        FormatNoText(NumberText, Total, '');
                    end;
                end;
            }
            trigger OnAfterGetRecord()
            var
                RecSalesInvHeader: Record "Sales Invoice Header";
                RecShipAddress: Record "Ship-to Address";
            begin
                if "Currency Code" = '' then begin
                    RecGeneralLedgerSetup.Get();
                    varCurrencyCode:=RecGeneralLedgerSetup."LCY Code";
                end
                else
                    varCurrencyCode:="Currency Code";
                If RecCounty.Get("Ship-to Country/Region Code")then;
                If RecCountyBill.Get("Bill-to Country/Region Code")then;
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
                var_Billing_Address:="Bill-to Address" + ', ' + "Bill-to Address 2" + ', ' + "Bill-to City" + ', ' + RecCountyBill.Name + ', ' + '-' + "Bill-to Post Code" + ', ' + "Sell-to Contact" + ', ' + "Sell-to Phone No.";
                If "Ship-to Code" = '' then var_Shipping_Address:=var_Billing_Address
                else
                begin
                    RecShipAddress.Reset();
                    RecShipAddress.SetRange(Code, "Ship-to Code");
                    If RecShipAddress.FindFirst()then var_Shipping_Address:=RecShipAddress.Address + ', ' + RecShipAddress."Address 2" + ', ' + RecShipAddress.City + ', ' + RecCounty.Name + ', ' + '-' + RecShipAddress."Post Code";
                end;
                If RecSalesInvHeader.Get("Applies-to Doc. No.")then begin
                    varInvoiceReferanceNo:=RecSalesInvHeader."No.";
                    varInvoiceDocumentDate:=RecSalesInvHeader."Posting Date";
                end;
            end;
        }
    }
    trigger OnInitReport()
    var
    begin
        Clear(var_Billing_Address);
        Clear(var_Shipping_Address);
        Clear(var_Description);
        Clear(varCompanyAddress);
        Clear(varCompanyAddress2);
        Clear(varCompanyCity);
        Clear(varCompanyCountry);
        Clear(varCompanyPostCode);
        Clear(varCompanyContactName);
        Clear(varCompanyContactNo);
        Clear(varVAT);
        RecCompanyInformation.SetAutoCalcFields(Picture);
        RecCompanyInformation.Get();
    end;
    // requestpage
    // {
    //     layout
    //     {
    //         area(Content)
    //         {
    //             group(GroupName)
    //             {
    //                 field(Name; SourceExpression)
    //                 {
    //                     ApplicationArea = All;
    //                 }
    //             }
    //         }
    //     }
    var RecGeneralLedgerSetup: Record "General Ledger Setup";
    varCurrencyCode: Code[10];
    RecCounty: Record "Country/Region";
    RecCountyBill: Record "Country/Region";
    RecCountyComp: Record "Country/Region";
    RecCompanyInformation: Record "Company Information";
    Location: Record Location;
    var_Billing_Address: Text;
    var_Shipping_Address: Text;
    var_Description: Text;
    varVAT: Decimal;
    varInvoiceReferanceNo: Code[35];
    varInvoiceDocumentDate: Date;
    varCompanyAddress: Text[100];
    varCompanyAddress2: Text[50];
    varCompanyCity: Text[30];
    varCompanyCountry: Text[50];
    varCompanyPostCode: code[20];
    varCompanyContactName: Text[100];
    varCompanyContactNo: Text[30];
    Total: Decimal;
    recLocation: Record Location;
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
    /// <summary>
     
    /// FormatNoText. 
     
    /// </summary>
     
    /// <param name="NoText">VAR array[2] of Text[80].</param>
     
    /// <param name="No">Decimal.</param>
     
    /// <param name="CurrencyCode">Code[10].</param>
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
    /// <summary>
     
    /// InitTextVariable. 
     
    /// </summary>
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
