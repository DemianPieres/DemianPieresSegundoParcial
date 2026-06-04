using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DemianPieresSegundoParcial
{
    public partial class Descargador : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnDescargar_Click(object sender, EventArgs e)
        {
            Page.Validate();

            if (!Page.IsValid)
            {
                return;
            }

            string nombreArchivo =
                GridView1.SelectedRow.Cells[2].Text;

            string ruta =
                Server.MapPath("~/files/")
                + nombreArchivo;

            Response.ContentType =
                "application/octet-stream";

            Response.AppendHeader(
                "Content-Disposition",
                "attachment; filename="
                + nombreArchivo);

            Response.TransmitFile(ruta);

            Response.End();
        }

        protected void CustomValidator1_ServerValidate(object source, ServerValidateEventArgs args)
        {
            //aca como paso de mas agregue un customvalidator par validar que se haya seleccionado un archivo antes de tocar en el boton de descargar, y en caso de no seleccionar tirar una alerta..
            args.IsValid =
            GridView1.SelectedRow != null;
        }
    }
}