
tableextension 53001 CustomerExt extends Customer
{
    fields
    {
        field(53000; "Strict Credit Block"; Boolean)
        {
            Caption = 'Strict Credit Block';
            DataClassification = ToBeClassified;
        }
    }
}
