pageextension 88100 "DOJ Business Manager RC" extends "Business Manager Role Center"
{
    actions
    {
        addlast(Embedding)
        {
            action(DOJDojoExercises)
            {
                ApplicationArea = All;
                Caption = 'Dojo', Comment = 'ESP="Dojo"';
                ToolTip = 'Open the Dojo exercises: hands-on Business Central training with belts and points.', Comment = 'ESP="Abre los ejercicios del Dojo: formación práctica de Business Central con cinturones y puntos."';
                RunObject = page "DOJ Exercise List";
            }
        }
        addlast(Sections)
        {
            group(DOJDojo)
            {
                Caption = 'Dojo', Comment = 'ESP="Dojo"';
                ToolTip = 'Train in Business Central with hands-on exercises, belts and points.', Comment = 'ESP="Entrene en Business Central con ejercicios prácticos, cinturones y puntos."';

                action(DOJExercises)
                {
                    ApplicationArea = All;
                    Caption = 'Dojo Exercises', Comment = 'ESP="Ejercicios del Dojo"';
                    ToolTip = 'Open the list of exercises, your belt and your points.', Comment = 'ESP="Abre la lista de ejercicios, su cinturón y sus puntos."';
                    RunObject = page "DOJ Exercise List";
                }
                action(DOJSetUpDojo)
                {
                    ApplicationArea = All;
                    Caption = 'Set Up the Dojo', Comment = 'ESP="Configurar el Dojo"';
                    ToolTip = 'Learn how the Dojo works and start your first exercise.', Comment = 'ESP="Conozca cómo funciona el Dojo y empiece su primer ejercicio."';
                    RunObject = page "DOJ Dojo Setup Wizard";
                }
            }
        }
    }
}
