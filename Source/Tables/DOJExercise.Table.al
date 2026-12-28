table 88100 "DOJ Exercise"
{
    Caption = 'Dojo Exercise', Comment = 'ESP="Ejercicio del Dojo"';
    DataClassification = CustomerContent;
    LookupPageId = "DOJ Exercise List";
    DrillDownPageId = "DOJ Exercise List";

    fields
    {
        field(1; Exercise;Enum "DOJ Exercise")
        {
            Caption = 'Exercise', Comment = 'ESP="Ejercicio"';
            ToolTip = 'Specifies the task to practise in Business Central.', Comment = 'ESP="Especifica la tarea que se practica en Business Central."';
        }
        field(2; Belt;Enum "DOJ Belt")
        {
            Caption = 'Belt', Comment = 'ESP="Cinturón"';
            ToolTip = 'Specifies the belt the exercise belongs to. You earn a belt when you pass all its exercises and those of the lower belts.', Comment = 'ESP="Especifica el cinturón al que pertenece el ejercicio. Consigue un cinturón cuando supera todos sus ejercicios y los de los cinturones inferiores."';
            Editable = false;
        }
        field(10; Points; Integer)
        {
            Caption = 'Points', Comment = 'ESP="Puntos"';
            ToolTip = 'Specifies the points you earn when you pass the exercise. Showing the hint halves them.', Comment = 'ESP="Especifica los puntos que gana al superar el ejercicio. Mostrar la pista los reduce a la mitad."';
            MinValue = 0;
        }
        field(11; "Practice Page ID"; Integer)
        {
            Caption = 'Practice Page ID', Comment = 'ESP="Id. página de práctica"';
            ToolTip = 'Specifies the Business Central page where you do the exercise.', Comment = 'ESP="Especifica la página de Business Central donde se hace el ejercicio."';
            TableRelation = AllObjWithCaption."Object ID" where("Object Type"=const(Page));
            BlankZero = true;
        }
        field(12; "Learn URL"; Text[250])
        {
            Caption = 'Microsoft Learn Lesson', Comment = 'ESP="Lección de Microsoft Learn"';
            ToolTip = 'Specifies the Microsoft Learn lesson that explains the theory behind the exercise.', Comment = 'ESP="Especifica la lección de Microsoft Learn que explica la teoría del ejercicio."';
            ExtendedDatatype = URL;
        }
        field(13; "Second Practice Page ID"; Integer)
        {
            Caption = 'Second Practice Page ID', Comment = 'ESP="Id. segunda página de práctica"';
            ToolTip = 'Specifies a second Business Central page that the exercise needs, for example the customer card where you assign a new posting group.', Comment = 'ESP="Especifica una segunda página de Business Central que necesita el ejercicio, por ejemplo la ficha de cliente donde se asigna un grupo contable nuevo."';
            TableRelation = AllObjWithCaption."Object ID" where("Object Type"=const(Page));
            BlankZero = true;
        }
        field(14; "Practice Report ID"; Integer)
        {
            Caption = 'Practice Report ID', Comment = 'ESP="Id. informe de práctica"';
            ToolTip = 'Specifies the batch job or report that the exercise runs, for example Close Income Statement.', Comment = 'ESP="Especifica el proceso o informe que ejecuta el ejercicio, por ejemplo Cerrar balance de ingresos."';
            TableRelation = AllObjWithCaption."Object ID" where("Object Type"=const(Report));
            BlankZero = true;
        }
        field(30; "User Filter"; Guid)
        {
            Caption = 'User Filter', Comment = 'ESP="Filtro usuario"';
            FieldClass = FlowFilter;
        }
        field(31; Status;Enum "DOJ Exercise Status")
        {
            Caption = 'Status', Comment = 'ESP="Estado"';
            ToolTip = 'Specifies whether you have started or passed the exercise.', Comment = 'ESP="Especifica si ha empezado o superado el ejercicio."';
            FieldClass = FlowField;
            CalcFormula = lookup("DOJ Exercise Progress".Status where(Exercise=field(Exercise), "User Security ID"=field("User Filter")));
            Editable = false;
        }
        field(32; "Points Earned"; Integer)
        {
            Caption = 'Points Earned', Comment = 'ESP="Puntos ganados"';
            ToolTip = 'Specifies the points you earned in the exercise.', Comment = 'ESP="Especifica los puntos que ganó en el ejercicio."';
            FieldClass = FlowField;
            CalcFormula = lookup("DOJ Exercise Progress"."Points Earned" where(Exercise=field(Exercise), "User Security ID"=field("User Filter")));
            Editable = false;
        }
        field(33; Attempts; Integer)
        {
            Caption = 'Checks', Comment = 'ESP="Comprobaciones"';
            ToolTip = 'Specifies how many times you asked the Dojo to check the exercise.', Comment = 'ESP="Especifica cuántas veces pidió al Dojo que comprobara el ejercicio."';
            FieldClass = FlowField;
            CalcFormula = lookup("DOJ Exercise Progress".Attempts where(Exercise=field(Exercise), "User Security ID"=field("User Filter")));
            Editable = false;
        }
    }
    keys
    {
        key(PK; Exercise)
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; Exercise, Belt, Points)
        {
        }
        fieldgroup(Brick; Exercise, Belt, Points, Status)
        {
        }
    }
    trigger OnDelete()
    var
        ExerciseProgress: Record "DOJ Exercise Progress";
    begin
        ExerciseProgress.SetRange(Exercise, Exercise);
        ExerciseProgress.DeleteAll();
    end;
}
