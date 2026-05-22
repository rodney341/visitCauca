using System;
using System.Collections.Generic;
using System.Web.Script.Serialization;

namespace TurismoCauca
{
    public partial class Default : System.Web.UI.Page
    {
        protected string DatosJson = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            var datos = new
            {
                hero =
                "https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?q=80&w=1600&auto=format&fit=crop",

                subregiones = new List<object>
                {
                    new
                    {
                        nombre = "Macizo Colombiano",

                        descripcion =
                        "Montañas, nacimientos de ríos y paisajes naturales impresionantes.",

                        imagen =
                        "https://images.unsplash.com/photo-1506744038136-46273834b3fb?q=80&w=1200&auto=format&fit=crop"
                    },

                    new
                    {
                        nombre = "Pacífico Caucano",

                        descripcion =
                        "Selva tropical, playas y riqueza cultural afrocolombiana.",

                        imagen =
                        "https://images.unsplash.com/photo-1507525428034-b723cf961d3e?q=80&w=1200&auto=format&fit=crop"
                    },

                    new
                    {
                        nombre = "Centro del Cauca",

                        descripcion =
                        "Historia, arquitectura colonial y tradición gastronómica.",

                        imagen =
                        "https://images.unsplash.com/photo-1519608487953-e999c86e7455?q=80&w=1200&auto=format&fit=crop"
                    },

                    new
                    {
                        nombre = "Oriente Caucano",

                        descripcion =
                        "Páramos, montañas y comunidades indígenas ancestrales.",

                        imagen =
                        "https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?q=80&w=1200&auto=format&fit=crop"
                    },
                    
                    new
                    {
                        nombre = "Norte Caucano",

                        descripcion =
                        "Páramos, montañas y comunidades indígenas ancestrales.",

                        imagen =
                        "https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?q=80&w=1200&auto=format&fit=crop"
                    },

                    new
                    {
                        nombre = "Sur del Cauca",

                        descripcion =
                        "Páramos, montañas y comunidades indígenas ancestrales.",

                        imagen =
                        "https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?q=80&w=1200&auto=format&fit=crop"
                    },
                    
                    new
                    {
                        nombre = "Piedemonte amozónico",

                        descripcion =
                        "Páramos, montañas y comunidades indígenas ancestrales.",

                        imagen =
                        "https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?q=80&w=1200&auto=format&fit=crop"
                    }
                },

                galeria = new List<string>
                {
                    "https://images.unsplash.com/photo-1501785888041-af3ef285b470?q=80&w=1200&auto=format&fit=crop",

                    "https://images.unsplash.com/photo-1470770841072-f978cf4d019e?q=80&w=1200&auto=format&fit=crop",

                    "https://images.unsplash.com/photo-1500534314209-a25ddb2bd429?q=80&w=1200&auto=format&fit=crop",

                    "https://images.unsplash.com/photo-1493246507139-91e8fad9978e?q=80&w=1200&auto=format&fit=crop",

                    "https://images.unsplash.com/photo-1506744038136-46273834b3fb?q=80&w=1200&auto=format&fit=crop",

                    "https://images.unsplash.com/photo-1511497584788-876760111969?q=80&w=1200&auto=format&fit=crop"
                }
            };

            JavaScriptSerializer serializer =
                new JavaScriptSerializer();

            DatosJson = serializer.Serialize(datos);
        }
    }
}