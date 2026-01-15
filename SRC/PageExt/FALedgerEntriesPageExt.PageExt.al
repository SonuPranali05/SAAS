pageextension 50003 FALedgerEntriesPageExt extends "FA Ledger Entries"
{
    layout
    {
        addafter(Description)
        {
            field("FA Class Code"; Rec."FA Class Code")
            {
                ApplicationArea = All;
                Caption = 'FA Class Code';
            }
            field("FA Subclass Code"; Rec."FA Subclass Code")
            {
                ApplicationArea = All;
                Caption = 'FA SubClass Code';
            }
        }
    }
}
