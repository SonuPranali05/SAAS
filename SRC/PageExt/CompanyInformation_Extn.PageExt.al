pageextension 99901 CompanyInformation_Extn extends "Company Information"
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
            Caption = 'Street 2';
            ShowMandatory = true;
        }
        addafter(City)
        {
            field(state; Rec.state)
            {
                ApplicationArea = all;
                ShowMandatory = true;
                Caption = 'Province/State';
            }
            field("State Arabic"; Rec."State Arabic")
            {
                ApplicationArea = all;
                Caption = 'Province/State Arabic';
                ShowMandatory = true;
            }
            field("District Name"; Rec."District Name")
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
            field("Building No"; Rec."Building No")
            {
                ApplicationArea = all;
                ShowMandatory = true;
            }
            field("CR No"; Rec."CR No.")
            {
                ApplicationArea = all;
            }
            field("Address Arabic"; Rec."Address Arabic")
            {
                ApplicationArea = all;
                Caption = 'Street Arabic';
            }
            field("Address Arabic2"; Rec."Address Arabic2")
            {
                ApplicationArea = all;
                Caption = 'Street Arabic2';
            }
            field(PlotNo; Rec.PlotNo)
            {
                ApplicationArea = all;
                Caption = 'Additional No.';
            }
        }
    }
    var myInt: Integer;
}
