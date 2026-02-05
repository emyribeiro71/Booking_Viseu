using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Booking_Viseu
{
    public partial class alojamentos : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Escrever a data atual no banner 
            txt_dataatual.Text = DateTime.Now.Date.ToLongDateString();

            // Adicionar ao Cookie dos Visitados o ID do Hotel escolhido
            if (Request.QueryString["cod_hotel"] != null)
            {
                if (Request.Cookies["visitados"] == null)
                    Response.Cookies["visitados"].Value = Request.QueryString["cod_hotel"].ToString();
                else
                {
                    if (!Request.Cookies["visitados"].Value.ToString().Contains(Request.QueryString["cod_hotel"].ToString() + " , "))
                        Response.Cookies["visitados"].Value = Request.Cookies["visitados"].Value.ToString() + " , " + Request.QueryString["cod_hotel"].ToString();


                }
                    
            }
        }
        protected void GDV_Alojamentos_SelectedIndexChanged(object sender, EventArgs e)
        {
            // Preencher o Banner com os dados do alojamento escolhido


            // Esconder o gridview com os dados dos alojamentos disponiveis
            GV_Alojamentos.Visible = false;

            // Mostrar o painel de reserva para iniciar o preenchimento dos dados do cliente

        }
        protected void data_saida_TextChanged(object sender, EventArgs e)
        {
            calcular_valor_pagar();
        }
        protected void Txt_DataEntrada_TextChanged(object sender, EventArgs e)
        {
            calcular_valor_pagar();
        }
        protected void calcular_valor_pagar()
        {
            // calcular o número de dias
            if (Txt_DataEntrada.Text != "" && data_saida.Text != "")
            {
                TimeSpan dias = DateTime.Parse(data_saida.Text) - DateTime.Parse(Txt_DataEntrada.Text);
                Txt_ndias.Text = dias.Days.ToString();
                string valor = Lbl_Valor.Text.Substring(0,Lbl_Valor.Text.Length - 2);
                Txt_Total.Text = ((double.Parse(valor) * int.Parse(Txt_ndias.Text)).ToString()) + " €";
            }
        }
        protected void Reservar_Click(object sender, EventArgs e)
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "Popup", "successalert();", true);
        }

        protected void GV_Alojamentos_SelectedIndexChanged(object sender, EventArgs e)
        {
            Lbl_Tipo_alojamento.Visible = true;
            Lbl_Valor.Visible = true;
            Lbl_Tipo_alojamento.Text = GV_Alojamentos.Rows[GV_Alojamentos.SelectedIndex].Cells[1].Text;
            Lbl_Valor.Text = GV_Alojamentos.Rows[GV_Alojamentos.SelectedIndex].Cells[4].Text;
            GV_Alojamentos.Visible = false;
            Painel_Reserva.Visible = false;

            // carregar a iamgem para oimg 
            Img_Alojamento.Visible = true;
            Painel_Reserva.Visible = true;
            Img_Alojamento.ImageUrl = "~/imagens/alojamentos" + GV_Alojamentos.Rows[GV_Alojamentos.SelectedIndex].Cells[1].Text + ".jpg";
        }

        protected void Txt_ndias_TextChanged(object sender, EventArgs e)
        {

        }
    }
}