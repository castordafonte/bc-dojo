enum 88102 "DOJ Exercise Status"
{
    Caption = 'Exercise Status', Comment = 'ESP="Estado del ejercicio"';
    Extensible = false;

    value(0; "Not Started")
    {
    Caption = 'Not Started', Comment = 'ESP="Sin empezar"';
    }
    value(1; "In Progress")
    {
    Caption = 'In Progress', Comment = 'ESP="En curso"';
    }
    value(2; Passed)
    {
    Caption = 'Passed', Comment = 'ESP="Superado"';
    }
}
