page 88101 "DOJ Exercise Card"
{
    Caption = 'Dojo Exercise', Comment = 'ESP="Ejercicio del Dojo"';
    AboutTitle = 'About exercise details', Comment = 'ESP="Acerca de los detalles del ejercicio"';
    AboutText = 'Read what the exercise asks for and where to practise it.', Comment = 'ESP="Lea qué pide el ejercicio y dónde practicarlo."';
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "DOJ Exercise";
    // The exercise comes from the catalog: the learner reads it and practises, never edits it.
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General', Comment = 'ESP="General"';

                field(Exercise; Rec.Exercise)
                {
                    Editable = false;
                }
                field(Belt; Rec.Belt)
                {
                    Style = Strong;
                }
                field(Points; Rec.Points)
                {
                }
                field(StatementField; StatementTxt)
                {
                    Caption = 'Statement', Comment = 'ESP="Enunciado"';
                    ToolTip = 'Specifies what you must do in Business Central to pass the exercise.', Comment = 'ESP="Especifica qué debe hacer en Business Central para superar el ejercicio."';
                    MultiLine = true;
                    Editable = false;
                }
            }
            group(Practice)
            {
                Caption = 'Practice', Comment = 'ESP="Práctica"';
                AboutTitle = 'Where to practise', Comment = 'ESP="Dónde practicar"';
                AboutText = 'The practice page is where you do the exercise. The Microsoft Learn lesson explains the theory first.', Comment = 'ESP="La página de práctica es donde hace el ejercicio. La lección de Microsoft Learn explica antes la teoría."';

                field("Practice Page ID"; Rec."Practice Page ID")
                {
                }
                field("Second Practice Page ID"; Rec."Second Practice Page ID")
                {
                }
                field("Practice Report ID"; Rec."Practice Report ID")
                {
                }
                field("Learn URL"; Rec."Learn URL")
                {
                }
            }
            group(MyProgress)
            {
                Caption = 'My Progress', Comment = 'ESP="Mi progreso"';

                field(Status; Rec.Status)
                {
                }
                field("Points Earned"; Rec."Points Earned")
                {
                }
                field(Attempts; Rec.Attempts)
                {
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            group(Dojo)
            {
                Caption = 'Dojo', Comment = 'ESP="Dojo"';

                action(TrainWithWizard)
                {
                    Caption = 'Train Step by Step', Comment = 'ESP="Entrenar paso a paso"';
                    ToolTip = 'Do the exercise step by step: read the statement, practise in Business Central and check your result.', Comment = 'ESP="Hace el ejercicio paso a paso: lea el enunciado, practique en Business Central y compruebe su resultado."';
                    Image = NextRecord;

                    trigger OnAction()
                    var
                        DojoMgt: Codeunit "DOJ Dojo Mgt.";
                    begin
                        DojoMgt.RunExercise(Rec.Exercise);
                        CurrPage.Update(false);
                    end;
                }
                action(OpenPracticePage)
                {
                    Caption = 'Open Practice Page', Comment = 'ESP="Abrir página de práctica"';
                    ToolTip = 'Open the Business Central page where you do the exercise.', Comment = 'ESP="Abre la página de Business Central donde se hace el ejercicio."';
                    Image = Open;

                    trigger OnAction()
                    var
                        DojoMgt: Codeunit "DOJ Dojo Mgt.";
                    begin
                        DojoMgt.OpenPracticePage(Rec);
                    end;
                }
                action(OpenLesson)
                {
                    Caption = 'Open Lesson', Comment = 'ESP="Abrir lección"';
                    ToolTip = 'Open the Microsoft Learn lesson that explains the theory behind the exercise.', Comment = 'ESP="Abre la lección de Microsoft Learn que explica la teoría del ejercicio."';
                    Image = Help;

                    trigger OnAction()
                    var
                        DojoMgt: Codeunit "DOJ Dojo Mgt.";
                    begin
                        DojoMgt.OpenLesson(Rec);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process', Comment = 'ESP="Inicio"';

                actionref(TrainWithWizard_Promoted; TrainWithWizard)
                {
                }
                actionref(OpenPracticePage_Promoted; OpenPracticePage)
                {
                }
                actionref(OpenLesson_Promoted; OpenLesson)
                {
                }
            }
        }
    }
    var StatementTxt: Text;
    trigger OnOpenPage()
    begin
        Rec.SetRange("User Filter", UserSecurityId());
    end;
    trigger OnAfterGetRecord()
    var
        ExerciseCatalog: Codeunit "DOJ Exercise Catalog";
    begin
        StatementTxt := ExerciseCatalog.GetStatement(Rec.Exercise);
    end;
}
