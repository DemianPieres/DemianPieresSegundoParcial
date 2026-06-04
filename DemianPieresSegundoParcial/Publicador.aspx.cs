using System;
using System.IO;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DemianPieresSegundoParcial
{
    public partial class Publicador : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (FileUpload1.HasFile)
            {
                if (FileUpload1.PostedFile.ContentLength < 2097152)
                {
                    string carpeta =
                        Server.MapPath("~/files/");

                    if (!Directory.Exists(carpeta))
                    {
                        Directory.CreateDirectory(carpeta);
                    }

                    string ruta =
                        carpeta + FileUpload1.FileName;

                    FileUpload1.SaveAs(ruta);

                    Usuario usuario =
                        (Usuario)Session["Usuario"];

                    SqlDataSource1.InsertParameters["nombreArchivo"]
                        .DefaultValue =
                        FileUpload1.FileName;

                    SqlDataSource1.InsertParameters["mail"]
                        .DefaultValue =
                        usuario.Mail;

                    SqlDataSource1.Insert();

                    GridView1.DataBind();
                }
            }
        }
    }
}