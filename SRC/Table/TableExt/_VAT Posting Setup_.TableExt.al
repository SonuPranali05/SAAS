tableextension 99911 "VAT Posting Setup" extends "VAT Posting Setup"
{
    fields
    {
        modify("VAT Clause Code")
        {
        trigger OnAfterValidate()
        var
            VATClause: Record "VAT Clause";
        begin
            VATClause.RESET;
            VATClause.SETRANGE(Code, Rec."VAT Clause Code");
            IF VATClause.FindFirst()THEN Rec."Tax Category":=VATClause."Description 2"
            Else If(Rec."VAT Clause Code" = '')then Rec."Tax Category":='S';
        end;
        }
    }
    trigger OnAfterInsert()
    begin
        If Rec."VAT Clause Code" = '' THEN Rec."Tax Category":='S' end;
}
