table 88102 "DOJ Check Buffer"
{
    Caption = 'Dojo Check Buffer', Comment = 'ESP="Búfer de comprobación del Dojo"';
    TableType = Temporary;
    DataClassification = SystemMetadata;

    fields
    {
        field(1; "Line No."; Integer)
        {
            Caption = 'Line No.', Comment = 'ESP="Nº línea"';
        }
        field(2; Description; Text[250])
        {
            Caption = 'Check', Comment = 'ESP="Comprobación"';
            ToolTip = 'Specifies what the Dojo checked in your data.', Comment = 'ESP="Especifica qué comprobó el Dojo en sus datos."';
        }
        field(3; Passed; Boolean)
        {
            Caption = 'Passed', Comment = 'ESP="Superado"';
            ToolTip = 'Specifies whether your data meets the check.', Comment = 'ESP="Especifica si sus datos cumplen la comprobación."';
        }
    }
    keys
    {
        key(PK; "Line No.")
        {
            Clustered = true;
        }
    }
}
