using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Booking_Viseu
{
    public partial class Visitados : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //filtrar hoteis de acordo com os cookies
            if (Request.Cookies["visitados"] == null)
            {
                Dados_hoteis_visitados.FilterExpression = "cod_hotel = -1";
            }
            else
            {
                List<string> lista_hoteis_visitados = Request.Cookies["visitados"].Value.ToString().Split(',').ToList();
                string filtro = "";
                foreach (var cod_hotel in lista_hoteis_visitados)
                {
                    if (filtro == "")
                        filtro = "cod_hotel = " + cod_hotel;
                    else
                        filtro += " or " + "cod_hotel = " + cod_hotel;
                }
                Dados_hoteis_visitados.FilterExpression = filtro;
            }


        }

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {
            

        }
    }
}