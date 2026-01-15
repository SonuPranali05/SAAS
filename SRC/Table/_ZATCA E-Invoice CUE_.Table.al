table 99908 "ZATCA E-Invoice CUE"
{
    Caption = 'ZATCA E-Invoice Integration Statistics';

    fields
    {
        field(1; "Primary Key"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(2; "No. of Sales Invoices"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = Count("Sales Invoice Header" WHERE("Posting Date"=FIELD("Date Filter")));
        }
        field(3; "Pending Sales Invoices"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = Count("Sales Invoice Header" WHERE("ZATCA Processed"=CONST(false), "Posting Date"=FIELD("Date Filter")));
        }
        field(4; "Processed Sales Invoices"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = Count("Sales Invoice Header" WHERE("ZATCA Processed"=CONST(true), "Posting Date"=FIELD("Date Filter")));
        }
        field(5; "Date Filter"; Date)
        {
            FieldClass = FlowFilter;
        }
        field(6; "No. of Sales Cr Memos"; Integer)
        {
            CalcFormula = Count("Sales Cr.Memo Header" WHERE("Posting Date"=FIELD("Date Filter")));
            FieldClass = FlowField;
        }
        field(7; "Pending Sales Cr Memos"; Integer)
        {
            CalcFormula = Count("Sales Cr.Memo Header" WHERE("ZATCA Processed"=CONST(false), "Posting Date"=FIELD("Date Filter")));
            FieldClass = FlowField;
        }
        field(8; "Processed Sales Cr Memos"; Integer)
        {
            CalcFormula = Count("Sales Cr.Memo Header" WHERE("ZATCA Processed"=CONST(true), "Posting Date"=FIELD("Date Filter")));
            FieldClass = FlowField;
        }
        field(9; "No. of Service Invoices"; Integer)
        {
            CalcFormula = Count("Service Invoice Header" WHERE("Posting Date"=FIELD("Date Filter")));
            FieldClass = FlowField;
        }
        field(10; "Pending Service Invoices"; Integer)
        {
            CalcFormula = Count("Service Invoice Header" WHERE("ZATCA Processed"=CONST(false), "Posting Date"=FIELD("Date Filter")));
            FieldClass = FlowField;
        }
        field(11; "Processed Service Invoices"; Integer)
        {
            CalcFormula = Count("Service Invoice Header" WHERE("ZATCA Processed"=CONST(true), "Posting Date"=FIELD("Date Filter")));
            FieldClass = FlowField;
        }
        field(12; "No. of Service Cr Memos"; Integer)
        {
            CalcFormula = Count("Service Cr.Memo Header" WHERE("Posting Date"=FIELD("Date Filter")));
            FieldClass = FlowField;
        }
        field(13; "Pending Service Cr Memos"; Integer)
        {
            CalcFormula = Count("Service Cr.Memo Header" WHERE("ZATCA Processed"=CONST(false), "Posting Date"=FIELD("Date Filter")));
            FieldClass = FlowField;
        }
        field(14; "Processed Service Cr Memos"; Integer)
        {
            CalcFormula = Count("Service Cr.Memo Header" WHERE("ZATCA Processed"=CONST(false), "Posting Date"=FIELD("Date Filter")));
            FieldClass = FlowField;
        }
    }
    keys
    {
        key(Key1; "Primary Key")
        {
        }
    }
    fieldgroups
    {
    }
}
