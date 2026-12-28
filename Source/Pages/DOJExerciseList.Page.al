page 88100 "DOJ Exercise List"
{
    Caption = 'Dojo Exercises', Comment = 'ESP="Ejercicios del Dojo"';
    AboutTitle = 'About the Dojo exercises', Comment = 'ESP="Acerca de los ejercicios del Dojo"';
    AboutText = 'Each exercise is a real task in Business Central. Do it on your data and the Dojo checks the result in the tables. Pass all the exercises of a belt to earn it, from white to black. **Train Step by Step** opens the selected exercise.', Comment = 'ESP="Cada ejercicio es una tarea real de Business Central. Hágala sobre sus datos y el Dojo comprueba el resultado en las tablas. Supere todos los ejercicios de un cinturón para conseguirlo, del blanco al negro. **Entrenar paso a paso** abre el ejercicio seleccionado."';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "DOJ Exercise";
    CardPageId = "DOJ Exercise Card";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Exercises)
            {
                field(Exercise; Rec.Exercise)
                {
                    Width = 40;
                }
                field(Belt; Rec.Belt)
                {
                    Style = Strong;
                }
                field(Points; Rec.Points)
                {
                }
                field(Status; Rec.Status)
                {
                    StyleExpr = StatusStyle;
                }
                field("Points Earned"; Rec."Points Earned")
                {
                }
                field(Attempts; Rec.Attempts)
                {
                }
            }
        }
        area(FactBoxes)
        {
            part(BeltFactBox; "DOJ Belt FactBox")
            {
                AboutTitle = 'Your belt', Comment = 'ESP="Su cinturón"';
                AboutText = 'Your belt, your points and the exercises you have passed. Showing a hint halves the points of an exercise.', Comment = 'ESP="Su cinturón, sus puntos y los ejercicios que ha superado. Mostrar una pista reduce a la mitad los puntos de un ejercicio."';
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
                    AboutTitle = 'Start here', Comment = 'ESP="Empiece aquí"';
                    AboutText = 'The wizard shows the statement, opens the page where you practise and checks your result.', Comment = 'ESP="El asistente muestra el enunciado, abre la página donde practicar y comprueba su resultado."';
                    Caption = 'Train Step by Step', Comment = 'ESP="Entrenar paso a paso"';
                    ToolTip = 'Do the selected exercise step by step: read the statement, practise in Business Central and check your result.', Comment = 'ESP="Hace el ejercicio seleccionado paso a paso: lea el enunciado, practique en Business Central y compruebe su resultado."';
                    Image = NextRecord;

                    trigger OnAction()
                    var
                        DojoMgt: Codeunit "DOJ Dojo Mgt.";
                    begin
                        DojoMgt.RunExercise(Rec.Exercise);
                        CurrPage.Update(false);
                    end;
                }
                action(ContinueTraining)
                {
                    Caption = 'Continue Training', Comment = 'ESP="Continuar entrenamiento"';
                    ToolTip = 'Open the first exercise you have not passed yet.', Comment = 'ESP="Abre el primer ejercicio que aún no ha superado."';
                    Image = Continue;

                    trigger OnAction()
                    var
                        DojoMgt: Codeunit "DOJ Dojo Mgt.";
                    begin
                        if not DojoMgt.ContinueTraining() then Message(AllPassedMsg);
                        CurrPage.Update(false);
                    end;
                }
                action(OpenLesson)
                {
                    Caption = 'Open Lesson', Comment = 'ESP="Abrir lección"';
                    ToolTip = 'Open the Microsoft Learn lesson that explains the theory behind the selected exercise.', Comment = 'ESP="Abre la lección de Microsoft Learn que explica la teoría del ejercicio seleccionado."';
                    Image = Help;

                    trigger OnAction()
                    var
                        DojoMgt: Codeunit "DOJ Dojo Mgt.";
                    begin
                        DojoMgt.OpenLesson(Rec);
                    end;
                }
            }
            group(Results)
            {
                Caption = 'Results', Comment = 'ESP="Resultados"';

                action(ResetProgress)
                {
                    Caption = 'Reset My Progress', Comment = 'ESP="Reiniciar mi progreso"';
                    ToolTip = 'Delete your progress and your points in all the exercises to start the Dojo again. The documents you posted stay in the company.', Comment = 'ESP="Elimina su progreso y sus puntos en todos los ejercicios para empezar de nuevo el Dojo. Los documentos que registró siguen en la empresa."';
                    Image = Delete;

                    trigger OnAction()
                    var
                        DojoMgt: Codeunit "DOJ Dojo Mgt.";
                    begin
                        DojoMgt.ResetProgress();
                        CurrPage.Update(false);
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
                actionref(ContinueTraining_Promoted; ContinueTraining)
                {
                }
                actionref(OpenLesson_Promoted; OpenLesson)
                {
                }
            }
            group(Category_Results)
            {
                Caption = 'Results', Comment = 'ESP="Resultados"';

                actionref(ResetProgress_Promoted; ResetProgress)
                {
                }
            }
        }
    }
    var StatusStyle: Text;
    AllPassedMsg: Label 'You have passed all the exercises. Well done, black belt!', Comment = 'ESP="Ha superado todos los ejercicios. ¡Bien hecho, cinturón negro!"';
    trigger OnOpenPage()
    var
        DojoMgt: Codeunit "DOJ Dojo Mgt.";
        DojoNotifications: Codeunit "DOJ Notifications";
    begin
        // New versions of the app can bring new exercises; existing ones are never changed.
        DojoMgt.LoadExercises();
        Rec.SetRange("User Filter", UserSecurityId());
        DojoNotifications.ShowListNotifications();
    end;
    trigger OnAfterGetRecord()
    begin
        case Rec.Status of Rec.Status::Passed: StatusStyle := Format(PageStyle::Favorable);
        Rec.Status::"In Progress": StatusStyle := Format(PageStyle::Ambiguous);
        else
            StatusStyle := Format(PageStyle::Standard);
        end;
    end;
}
