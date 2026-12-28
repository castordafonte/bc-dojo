table 88101 "DOJ Exercise Progress"
{
    Caption = 'Dojo Exercise Progress', Comment = 'ESP="Progreso de ejercicio del Dojo"';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "User Security ID"; Guid)
        {
            Caption = 'User Security ID', Comment = 'ESP="Id. seguridad usuario"';
            DataClassification = EndUserPseudonymousIdentifiers;
        }
        field(2; Exercise;Enum "DOJ Exercise")
        {
            Caption = 'Exercise', Comment = 'ESP="Ejercicio"';
        }
        field(3; "User ID"; Code[50])
        {
            Caption = 'User ID', Comment = 'ESP="Id. usuario"';
            DataClassification = EndUserIdentifiableInformation;
        }
        field(10; Status;Enum "DOJ Exercise Status")
        {
            Caption = 'Status', Comment = 'ESP="Estado"';
        }
        field(11; "Started At"; DateTime)
        {
            Caption = 'Started At', Comment = 'ESP="Empezado el"';
        }
        field(12; "Passed At"; DateTime)
        {
            Caption = 'Passed At', Comment = 'ESP="Superado el"';
        }
        field(20; Attempts; Integer)
        {
            Caption = 'Checks', Comment = 'ESP="Comprobaciones"';
        }
        field(21; "Hint Used"; Boolean)
        {
            Caption = 'Hint Used', Comment = 'ESP="Pista usada"';
        }
        field(22; "Points Earned"; Integer)
        {
            Caption = 'Points Earned', Comment = 'ESP="Puntos ganados"';
        }
    }
    keys
    {
        key(PK; "User Security ID", Exercise)
        {
            Clustered = true;
        }
    }
}
