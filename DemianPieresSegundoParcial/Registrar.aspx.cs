using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DemianPieresSegundoParcial
{
    public partial class Registrar : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnRegistrar_Click(object sender, EventArgs e)
        {
            Usuario usuario = new Usuario();

            usuario.Mail = txtMail.Text;

            usuario.TipoUsuario =
                ddlTipoUsuario.SelectedItem.Text;

            Session["Usuario"] = usuario;

            HttpCookie cookie =
                new HttpCookie("colorFondo");

            cookie.Value =
                ddlColor.SelectedItem.Text;

            cookie.Expires =
                DateTime.Now.AddDays(3);

            Response.Cookies.Add(cookie);

            Response.Redirect("Login.aspx");
        }
    }
}