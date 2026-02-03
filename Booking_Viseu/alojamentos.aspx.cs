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
            txt_dataatual.Text = DateTime.Now.Date.ToString();

            // Adicionar ao Cookie dos Visitados o ID do Hotel escolhido

        }
        protected void GDV_Alojamentos_SelectedIndexChanged(object sender, EventArgs e)
        {
            // Preencher o Banner com os dados do alojamento escolhido


            // Esconder o gridview com os dados dos alojamentos disponiveis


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
    }
}