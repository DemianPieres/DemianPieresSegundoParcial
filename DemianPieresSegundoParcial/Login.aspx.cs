using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DemianPieresSegundoParcial
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["Usuario"] != null)
                {
                    Usuario usuario =
                        (Usuario)Session["Usuario"];

                    txtMail.Text =
                        usuario.Mail;
                }

                if (Request.Cookies["colorFondo"] != null)
                {
                    string color =
                        Request.Cookies["colorFondo"].Value;

                    Panel1.BackColor =
                        System.Drawing.Color.FromName(color);
                }
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            Usuario usuario =
            (Usuario)Session["Usuario"];

            if (usuario.TipoUsuario == "Publicador")
            {
                Response.Redirect("Publicador.aspx");
            }
            else
            {
                Response.Redirect("Descargador.aspx");
            }
        }
    }
}