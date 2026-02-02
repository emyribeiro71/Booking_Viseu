<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Hoteis.aspx.cs" Inherits="Booking_Viseu.Hoteis" %>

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

        .auto-style3 {
            font-size: medium;
        }

        .auto-style4 {
            width: 100%;
        }

        .auto-style5 {
            width: 159px;
            height: 39px;
            text-align: right;
        }

        .auto-style6 {
            height: 39px;
            width: 359px;
        }
    </style>


</head>

<body style="background-image:url(imagens/site/fundo.jpg)">

    <form id="form1" runat="server">
    
        <div>

            <!-- Banner -->
            <table align="center" cellpadding="0" cellspacing="0" class="auto-style1">
                <tr>
                    <td class="auto-style2" style="background-image: url('Imagens/Site/Banner.png')"></td>
                </tr>
                <tr>
                    <td class="auto-style3">
                        <br />

                        <!-- Escolha da categoria do Hotel -->
                        <table cellpadding="0" cellspacing="8" class="auto-style4" style="background-color: #FFCC66">
                            <tr>
                                <td class="auto-style5">Escolha a Categoria</td>
                                <td class="auto-style6">
                                    <asp:DropDownList ID="DDL_Categorias" runat="server" AutoPostBack="True" DataSourceID="Categorias" DataTextField="Categoria" DataValueField="Categoria">
                                    </asp:DropDownList>
                                    <asp:SqlDataSource ID="Categorias" runat="server" ConnectionString="<%$ ConnectionStrings:Bd_HoteisConnectionString %>" SelectCommand="SELECT DISTINCT [Categoria] FROM [Hoteis] ORDER BY [Categoria]"></asp:SqlDataSource>
                                </td>
                                <td style="text-align: right">
                                    
                                    <!-- Data atual (Preencher pelos alunos) -->
                                    <%  Response.Write(DateTime.Now.ToLongDateString().ToString()); %>
                                </td>
                            </tr>
                        </table>
                        &nbsp;

                        <!-- Lista de hoteis disponiveis na categoria escolhida pelo utilziador -->
                        <table cellpadding="10" cellspacing="0" class="auto-style4">
                            <tr>
                                <td>
                                    <asp:GridView ID="GV_Hoteis" runat="server" AutoGenerateColumns="False" BackColor="LightGoldenrodYellow" BorderColor="Tan" BorderWidth="1px" CellPadding="2" DataKeyNames="Cod_Hotel" DataSourceID="Lista_Hoteis" ForeColor="Black" GridLines="None" AllowPaging="True" OnSelectedIndexChanged="GV_Hoteis_SelectedIndexChanged" PageSize="3">
                                        <AlternatingRowStyle BackColor="PaleGoldenrod" />
                                        <Columns>
                                            <asp:ImageField DataImageUrlField="Cod_Hotel" DataImageUrlFormatString="~/imagens/hoteis/{0}.jpg">
                                            </asp:ImageField>
                                            <asp:BoundField DataField="Cod_Hotel" HeaderText="Cod_Hotel" ReadOnly="True" SortExpression="Cod_Hotel" Visible="False" />
                                            <asp:BoundField DataField="Nome" HeaderText="Nome" SortExpression="Nome" />
                                            <asp:BoundField DataField="Descrição" HeaderText="Descrição" SortExpression="Descrição" />
                                            <asp:BoundField DataField="Categoria" HeaderText="Categoria" SortExpression="Categoria" Visible="False" />
                                            <asp:BoundField DataField="Localização" HeaderText="Localização" SortExpression="Localização" />
                                            <asp:HyperLinkField DataNavigateUrlFields="site" Text="Ver site" />
                                            <asp:CommandField ButtonType="Button" SelectText="Ver quartos" ShowSelectButton="True" />
                                        </Columns>
                                        <FooterStyle BackColor="Tan" />
                                        <HeaderStyle BackColor="Tan" Font-Bold="True" />
                                        <PagerStyle BackColor="PaleGoldenrod" ForeColor="DarkSlateBlue" HorizontalAlign="Center" />
                                        <SelectedRowStyle BackColor="DarkSlateBlue" ForeColor="GhostWhite" />
                                        <SortedAscendingCellStyle BackColor="#FAFAE7" />
                                        <SortedAscendingHeaderStyle BackColor="#DAC09E" />
                                        <SortedDescendingCellStyle BackColor="#E1DB9C" />
                                        <SortedDescendingHeaderStyle BackColor="#C2A47B" />
                                    </asp:GridView>
                                    <asp:SqlDataSource ID="Lista_Hoteis" runat="server" ConnectionString="<%$ ConnectionStrings:Bd_HoteisConnectionString %>" SelectCommand="SELECT * FROM [Hoteis] WHERE ([Categoria] = @Categoria)">
                                        <SelectParameters>
                                            <asp:ControlParameter ControlID="DDL_Categorias" Name="Categoria" PropertyName="SelectedValue" Type="String" />
                                        </SelectParameters>
                                    </asp:SqlDataSource>
                                    <asp:SqlDataSource ID="SqlDataSource1" runat="server"></asp:SqlDataSource>
                                    <br />
                                    <br />
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>

        </div>
    </form>
</body>
</html>
