using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Booking_Viseu
{
    public partial class Hoteis : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void GV_Hoteis_SelectedIndexChanged(object sender, EventArgs e)
        {
            Response.Redirect("alojamentos.aspx?cod_hotel=" + GV_Hoteis.SelectedValue);
        }
    }
}