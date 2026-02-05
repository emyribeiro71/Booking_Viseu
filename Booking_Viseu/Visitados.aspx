<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Visitados.aspx.cs" Inherits="Booking_Viseu.Visitados" %>

<!DOCTYPE html>

<head runat="server">

    <title>Booking Viseu</title>


    <!-- Classes de CSS para formatação de elementos de FrontEnd -->

    <style type="text/css">
        .auto-style1 {
            width: 800px;
            height: 297px;
        }

        .auto-style2 {
            height: 200px;
        }
    </style>


</head>

<body style="background-image: url(imagens/site/fundo.jpg)">

    <form id="form1" runat="server">

        <div>

            <!-- Banner -->
            <table align="center" cellpadding="0" cellspacing="0" class="auto-style1">
                <tr>
                    <td class="auto-style2" style="background-image: url('Imagens/Site/Banner.png')"></td>
                </tr>
                <tr>
                    <td class="auto-style3">
                        <asp:DataList ID="DataList1" runat="server" CellPadding="20" DataKeyField="Cod_Hotel" DataSourceID="Dados_hoteis_visitados" RepeatColumns="3">
                            <ItemTemplate>
                                &nbsp;<asp:Image ID="Image1" runat="server" Height="99px" ImageUrl='<%# Eval("Cod_Hotel", "~/imagens/hoteis/{0}.jpg") %>' Width="96px" />
                                <br />
                                <asp:Label ID="NomeLabel" runat="server" Font-Bold="True" Font-Size="Large" Text='<%# Eval("Nome") %>' />
                                <br />
                                <asp:Label ID="DescriçãoLabel" runat="server" Text='<%# Eval("Descrição") %>' />
                                <br />
                                <asp:LinkButton ID="LinkButton1" runat="server" PostBackUrl='<%# Eval("Cod_Hotel", "visitados.aspx?cod_hotel={0}") %>'>Ver mais...</asp:LinkButton>
                                <br />
<br />
                            </ItemTemplate>
                        </asp:DataList>
                        <asp:DetailsView ID="DetailsView1" runat="server" AutoGenerateRows="False" BackColor="#DEBA84" BorderColor="#DEBA84" BorderStyle="None" BorderWidth="1px" CellPadding="3" CellSpacing="2" DataKeyNames="Cod_Hotel" DataSourceID="Dados_hotel_escolhido" Height="50px" Width="125px">
                            <EditRowStyle BackColor="#738A9C" Font-Bold="True" ForeColor="White" />
                            <Fields>
                                <asp:BoundField DataField="Cod_Hotel" HeaderText="Cod_Hotel" ReadOnly="True" SortExpression="Cod_Hotel" />
                                <asp:BoundField DataField="Site" HeaderText="Site" SortExpression="Site" />
                                <asp:BoundField DataField="Nome" HeaderText="Nome" SortExpression="Nome" />
                                <asp:BoundField DataField="Descrição" HeaderText="Descrição" SortExpression="Descrição" />
                                <asp:BoundField DataField="Categoria" HeaderText="Categoria" SortExpression="Categoria" />
                                <asp:BoundField DataField="Localização" HeaderText="Localização" SortExpression="Localização" />
                            </Fields>
                            <FooterStyle BackColor="#F7DFB5" ForeColor="#8C4510" />
                            <HeaderStyle BackColor="#A55129" Font-Bold="True" ForeColor="White" />
                            <PagerStyle ForeColor="#8C4510" HorizontalAlign="Center" />
                            <RowStyle BackColor="#FFF7E7" ForeColor="#8C4510" />
                        </asp:DetailsView>
                        <asp:SqlDataSource ID="Dados_hotel_escolhido" runat="server" ConnectionString="<%$ ConnectionStrings:Bd_HoteisConnectionString %>" SelectCommand="SELECT * FROM [Hoteis] WHERE ([Cod_Hotel] = @Cod_Hotel)">
                            <SelectParameters>
                                <asp:QueryStringParameter Name="Cod_Hotel" QueryStringField="cod_hotel" Type="Int32" />
                            </SelectParameters>
                        </asp:SqlDataSource>
                        <asp:SqlDataSource ID="Dados_hoteis_visitados" runat="server" ConnectionString="<%$ ConnectionStrings:Bd_HoteisConnectionString %>" SelectCommand="SELECT [Nome], [Cod_Hotel], [Descrição] FROM [Hoteis]"></asp:SqlDataSource>
                        <br />
                </tr>
            </table>

        </div>
    </form>
</body>
