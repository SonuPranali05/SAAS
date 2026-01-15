tableextension 99905 SalesHeader_Extn extends "Sales Header"
{
    fields
    {
        field(99900; billingreferenceno; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(99905; "Invoice Note"; Text[250])
        {
        }
        field(99907; "Invoice Type";Enum "ZATCA Invoice Type")
        {
            trigger OnValidate()
            var
                Cust: Record Customer;
                Country: Record "Country/Region";
            begin
                Cust.REset;
                IF Cust.GET(Rec."Sell-to Customer No.")THEN begin
                    If Country.GET(Cust."Country/Region Code")THEN;
                    If Rec."Invoice Type" = Rec."Invoice Type"::B2B then begin
                        If(Rec."VAT Registration No." = '') AND (Country."ISO Code" = 'SA')then Error('VAT Registration No. should not be blank for B2B invoice.');
                    end
                    else
                    BEGIN
                        If Rec."Invoice Type" = Rec."Invoice Type"::B2C then If(Rec."VAT Registration No." <> '') AND (Country."ISO Code" = 'SA')then Error('VAT Registration No. should be blank for B2B invoice.');
                    END;
                end;
                If(Rec."VAT Registration No." = '') AND (Country."ISO Code" = 'SA') AND (Rec."Invoice Type" = Rec."Invoice Type"::B2B)THEN Error('VAT Registration No. should not be blank for B2B invoice.');
                If(Rec."VAT Registration No." <> '') AND (Country."ISO Code" = 'SA') AND (Rec."Invoice Type" = Rec."Invoice Type"::B2C)THEN Error('VAT Registration No. should be blank for B2C invoice.');
            End;
        }
        modify("Sell-to Customer No.")
        {
        trigger OnAfterValidate()
        var
            Cust: Record Customer;
        begin
            If "Sell-to Customer No." <> '' THEN BEGIN
                //Cust.RESET;
                IF Cust.GET(Rec."Sell-to Customer No.")THEN begin
                    IF Cust."Country/Region Code" = '' THEN Error('Country/Region Code is blank on customer card. Please update.');
                    IF Cust."Customer Type" = Cust."Customer Type"::" " then Error('Customer type can not be blank on customer card.');
                    if Cust."Customer Type" = Cust."Customer Type"::B2B then Rec."Invoice Type":=Rec."Invoice Type"::B2B;
                    if Cust."Customer Type" = Cust."Customer Type"::B2C then Rec."Invoice Type":=Rec."Invoice Type"::B2C;
                    if Cust."Customer Type" = Cust."Customer Type"::" " then Rec."Invoice Type":=Rec."Invoice Type"::" ";
                    Rec.Modify;
                end;
            END;
        end;
        }
    }
    trigger OnAfterModify()
    var
        Cust: Record Customer;
        Country: Record "Country/Region";
    begin
        Cust.RESET;
        IF Cust.GET(Rec."Sell-to Customer No.")THEN BEGIN
            IF Country.GET(Cust."Country/Region Code")THEN;
            //If (Rec."VAT Registration No." = '') AND (Country."ISO Code" = 'SA') then
            //    Rec."Invoice Type" := Rec."Invoice Type"::B2B;
            If(Rec."VAT Registration No." = '') AND (Country."ISO Code" <> 'SA') AND (Cust."Buyer ID" <> '')then Rec."Invoice Type":=Rec."Invoice Type"::B2B;
            If(Rec."VAT Registration No." = '') // AND  (Country."ISO Code" = 'SA') 
            AND (Cust."Buyer ID" = '')then Rec."Invoice Type":=Rec."Invoice Type"::B2C;
            // If (Rec."VAT Registration No." = '') AND (Country."ISO Code" = 'SA') AND (Cust."Buyer ID" <> '') then
            //     Rec."Invoice Type" := Rec."Invoice Type"::B2B;
            If((Rec."VAT Registration No." <> '') OR (Cust."Buyer ID" <> '')) AND (Country."ISO Code" = 'SA')then Rec."Invoice Type":=Rec."Invoice Type"::B2B;
            if Rec."Invoice Type" = Rec."Invoice Type"::" " then begin
                error('Define right combination of Customer Type (B2B/B2C) on Customer Card,WithOut that you can not proceed');
            end;
        END;
    end;
}
