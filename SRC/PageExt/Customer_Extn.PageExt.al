pageextension 99902 Customer_Extn extends "Customer Card"
{
    layout
    {
        modify("Address")
        {
            Caption = 'Street';
            ShowMandatory = true;
        }
        modify("Address 2")
        {
            Caption = 'Additional Street';
        }
        modify("Name 2")
        {
            Caption = 'Buyer Name Arabic';
            ShowMandatory = true;
        }
        modify("Name")
        {
            Caption = 'Buyer Name';
            ShowMandatory = true;
        }
        modify("Country/Region Code")
        {
            Caption = 'Buyer Country Code';
            ShowMandatory = true;
        }
        modify("VAT Registration No.")
        {
            Caption = 'Buyer VAT No./Group VAT No.';
            ShowMandatory = true;
        }
        // modify("Registration Number")
        // {
        //     Caption = 'No. in Arabic/Registration Number';
        //     ShowMandatory = true;
        //     Visible = false;
        // }
        // Add changes to page layout here
        ////moveafter("No."; "Registration Number")
        addafter(City)
        {
            field("House/Apartment No."; Rec."House/Apartment No.")
            {
                ApplicationArea = all;
                ShowMandatory = true;
                Caption = 'Building No.';

                trigger OnValidate()
                var
                begin
                    Rec.PlotNo:=Rec."House/Apartment No.";
                end;
            }
            field(state; Rec.state)
            {
                ApplicationArea = all;
                Caption = 'Province/State';
            }
            field("State Arabic"; Rec."State Arabic")
            {
                ApplicationArea = all;
                Caption = 'Province/State Arabic';
            }
            field(District; Rec.District)
            {
                ApplicationArea = all;
                Caption = 'District/Neighborhood';
                ShowMandatory = true;
            }
            field("District Arabic"; Rec."District Arabic")
            {
                ApplicationArea = all;
                Caption = 'District/Neighborhood Arabic';
                ShowMandatory = true;
            }
            // field("CustomerType"; Rec."Customer Type")
            // {
            //     ApplicationArea = all;
            //     ShowMandatory = true;
            // }
            field("Address Arabic"; Rec."Address Arabic")
            {
                ApplicationArea = all;
                ShowMandatory = true;
                Caption = 'Street Arabic';
            }
            field("Address 2 Arabic"; Rec."Address 2 Arabic")
            {
                ApplicationArea = all;
                Caption = 'Additional Street Arabic';
            }
            field(PlotNo; Rec.PlotNo)
            {
                ApplicationArea = all;
                Caption = 'Additional No';
            }
        }
        addafter(GLN)
        {
            field("Buyer ID Type"; Rec."Buyer ID Type")
            {
                ApplicationArea = All;
            }
            Field("Buyer ID"; Rec."Buyer ID")
            {
                ApplicationArea = all;
                Caption = 'Buyer Other ID/CR No.';
            }
        }
    }
    trigger OnQueryClosePage(CloseAction: Action): Boolean var
        Country: record "Country/Region";
        IsCriteriaMeet: Boolean;
    begin
        IsCriteriaMeet:=false;
        IF Country.GET(Rec."Country/Region Code")THEN;
        If(Rec."VAT Registration No." = '') AND (Country."ISO Code" <> 'SA') AND (REc."Buyer ID" <> '')then begin
            Rec."Customer Type":=Rec."Customer Type"::B2B;
            IsCriteriaMeet:=true;
        end;
        If(Rec."VAT Registration No." = '') // AND (Country."ISO Code" = 'SA') 
        AND (Rec."Buyer ID" = '')then begin
            Rec."Customer Type":=Rec."Customer Type"::B2C;
            IsCriteriaMeet:=true;
        end;
        If((Rec."VAT Registration No." <> '') OR (Rec."Buyer ID" <> '')) AND (Country."ISO Code" = 'SA')then begin
            Rec."Customer Type":=Rec."Customer Type"::B2B;
            IsCriteriaMeet:=true;
        end;
        if(IsCriteriaMeet = false)then begin
            error('Define right combination of Customer Type (B2B/B2C) on Customer Card,WithOut that you can not proceed');
            exit(false);
        end;
    END;
    var myInt: Integer;
}
