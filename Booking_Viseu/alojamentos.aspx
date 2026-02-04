<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="alojamentos.aspx.cs" Inherits="Booking_Viseu.alojamentos" %>

<!DOCTYPE html>

<head runat="server">

    <!-- CDN para o Bootstrap -->
     <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" />

    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title>Booking Viseu</title>

    <!-- Script para caixa de informação -->
    <script src="https://unpkg.com/sweetalert/dist/sweetalert.min.js"></script>
    	<script type="text/javascript">
            function successalert() {
                swal({
                    title: 'Booking Viseu (c) 2022',
                    text: 'A sua reserva foi efetuada com sucesso.\nEsperamos por si na data indicada.\nMuito Obrigado.',
                    type: 'success'
                })
            }
        </script>

    <!-- Função para validar tamanho do código promocional -->
    <script type="text/ecmascript">
        function validar_comprimento(sender, args) {
            debugger;
            if (args.Value.length != 5)
                return args.IsValid = false;
            else
                return args.IsValid = true;
        }
    </script>


    <!-- Classes de CSS para formatação de elementos de FrontEnd --> 
   
    <style type="text/css">
        
        .espacamento {
            padding: 20px;
        }

        .espacamento_alojamento {
            padding: 5px;
        }

        .auto-style3 {
            font-family: Arial;
            font-size: medium;
        }

        .auto-style5 {
            font-family: Arial;
            font-weight: bold;
            font-size: medium;
            color: #245269;
        }

        .auto-style6 {
            width: 1005px;
            height: 87px;
        }

    </style>

    <script>
        function Validar_codigo(sender, arg)
        {
            if (arg.Value == "ESENDESCONTO")
                return agr.IsValid = true;
            else 
                return agr.IsValid = false;

        }
    </script>
</head>


<body style="background-image:url(imagens/site/fundo.jpg)">
    
    <form id="form1" runat="server">

        <!-- Banner -->
        <div class="container" style="width: 60%; height: 200px">
            <img src="imagens/site/Banner.png" style="width: 100%; height: 100%" />
        </div>
        <br />

        <!-- Dados do Hotel e alojamento escolhido -->
        <div class="container" style="width: 58%; height: 110px; background-color: antiquewhite; padding-bottom:10px">
            <table style="vertical-align: middle">
                <tr>
                    <td style="padding-right: 5px; padding-top:15px; vertical-align: middle; width:30%">
                       
                        <!-- Dados do Hotel -->
                        


                        <asp:FormView ID="FormView1" runat="server" DataKeyNames="Cod_Hotel" DataSourceID="Dados_Hotel_Escolhido" Height="76px" Width="163px">
                            <EditItemTemplate>
                                Cod_Hotel:
                                <asp:Label ID="Cod_HotelLabel1" runat="server" Text='<%# Eval("Cod_Hotel") %>' />
                                <br />
                                Nome:
                                <asp:TextBox ID="NomeTextBox" runat="server" Text='<%# Bind("Nome") %>' />
                                <br />
                                Categoria:
                                <asp:TextBox ID="CategoriaTextBox" runat="server" Text='<%# Bind("Categoria") %>' />
                                <br />
                                <asp:LinkButton ID="UpdateButton" runat="server" CausesValidation="True" CommandName="Update" Text="Update" />
                                &nbsp;<asp:LinkButton ID="UpdateCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" />
                            </EditItemTemplate>
                            <InsertItemTemplate>
                                Cod_Hotel:
                                <asp:TextBox ID="Cod_HotelTextBox" runat="server" Text='<%# Bind("Cod_Hotel") %>' />
                                <br />
                                Nome:
                                <asp:TextBox ID="NomeTextBox" runat="server" Text='<%# Bind("Nome") %>' />
                                <br />
                                Categoria:
                                <asp:TextBox ID="CategoriaTextBox" runat="server" Text='<%# Bind("Categoria") %>' />
                                <br />
                                <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Insert" />
                                &nbsp;<asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" />
                            </InsertItemTemplate>
                            <ItemTemplate>
                                &nbsp;<asp:Image ID="Image2" runat="server" Height="72px" ImageUrl='<%# Eval("Cod_Hotel", "~/imagens/hoteis/{0}.jpg") %>' Width="74px" />
                                <br />
                                <asp:Label ID="NomeLabel" runat="server" Text='<%# Bind("Nome") %>' />
                                <br />
                                <asp:Label ID="CategoriaLabel" runat="server" Text='<%# Bind("Categoria") %>' />
                                <br />
                                <br />

                            </ItemTemplate>
                        </asp:FormView>
                        <asp:SqlDataSource ID="Dados_Hotel_Escolhido" runat="server" ConnectionString="<%$ ConnectionStrings:Bd_HoteisConnectionString %>" SelectCommand="SELECT [Cod_Hotel], [Nome], [Categoria] FROM [Hoteis] WHERE ([Cod_Hotel] = @Cod_Hotel)">
                            <SelectParameters>
                                <asp:QueryStringParameter Name="Cod_Hotel" QueryStringField="cod_hotel" Type="Int32" />
                            </SelectParameters>
                        </asp:SqlDataSource>
                        <asp:SqlDataSource ID="SqlDataSource1" runat="server"></asp:SqlDataSource>
                        


                    </td>

                    <td style="vertical-align:middle; width:50%" >

                        <!-- Dados do Alojamento -->
                
                        <table class="nav-justified">
                            <tr>
                                
                                <td style="width:20%">
                                    <asp:Image ID="Img_Alojamento" runat="server" style="width:75px; height:75px" BorderStyle="Solid" BorderWidth="2px" ImageUrl="~/imagens/alojamentos/1.jpg" Visible="False" />
                                </td>
                                <td style="width:80%; padding-left:15px">
                                    <strong>
                                         <asp:Label ID="Lbl_Tipo_alojamento" runat="server" style="width:100px" Text="Label" CssClass="auto-style3" Visible="False"></asp:Label>
                                         <br />
                                         <asp:Label ID="Lbl_Valor" runat="server" Text="Label" style="width:100px" CssClass="auto-style5" Visible="False"></asp:Label>
                                    </strong>
                                </td>
                            </tr>
                        </table>
                        
                    </td>

                    <td style="padding: 10px; vertical-align: middle; padding-left: 20px">
                        <asp:TextBox ID="txt_dataatual" style="text-align:right" runat="server" BorderStyle="None" ReadOnly="True" BackColor="antiquewhite" Width="100px" Visible="False"></asp:TextBox>
                    </td>

                </tr>
            </table>

            <!-- lista de alojamentos do hotel -->


            
            <asp:GridView ID="GV_Alojamentos" runat="server" AutoGenerateColumns="False" DataSourceID="Dados_Alojamentos_hotel" OnSelectedIndexChanged="GV_Alojamentos_SelectedIndexChanged">
                <Columns>
                    <asp:ImageField DataImageUrlField="id_alojamento" DataImageUrlFormatString="~/imagens/alojamento/{0}.jpg">
                        <ControlStyle Height="80px" Width="80px" />
                    </asp:ImageField>
                    <asp:BoundField DataField="Topologia" HeaderText="Topologia" SortExpression="Topologia">
                    <ItemStyle Font-Bold="True" />
                    </asp:BoundField>
                    <asp:BoundField DataField="Descrição" HeaderText="Descrição" SortExpression="Descrição" />
                    <asp:BoundField DataField="Regime" HeaderText="Regime" SortExpression="Regime">
                    <ItemStyle Font-Bold="True" />
                    </asp:BoundField>
                    <asp:BoundField DataField="Preço" DataFormatString="{0:c}" HeaderText="Preço" SortExpression="Preço" ValidateRequestMode="Enabled" />
                    <asp:CommandField ButtonType="Image" SelectImageUrl="~/Imagens/Site/botao_reservar.png" ShowSelectButton="True" />
                </Columns>
            </asp:GridView>
            <asp:SqlDataSource ID="Dados_Alojamentos_hotel" runat="server" ConnectionString="<%$ ConnectionStrings:Bd_HoteisConnectionString %>" SelectCommand="SELECT [Topologia], [Descrição], [Regime], [Preço], [Id_Alojamento] FROM [Alojamentos] WHERE ([Cod_Hotel] = @Cod_Hotel)">
                <SelectParameters>
                    <asp:QueryStringParameter Name="Cod_Hotel" QueryStringField="cod_hotel" Type="Int32" />
                </SelectParameters>
            </asp:SqlDataSource>
            <asp:SqlDataSource ID="SqlDataSource2" runat="server"></asp:SqlDataSource>


            
            <br />

            <!-- Painel com os dados da Reserva -->
            <asp:Panel ID="Painel_Reserva" runat="server" Visible="False" style="width:100%">
                <div class="panel panel-warning">
                    <div class="panel-heading">Dados da Reserva</div>
                    <div class="panel-body">

                        <table style="width:100%">
                            <tr>
                                <td style="width:20%">
                                    <div class="form-group">
                                        <label for="email">Data Entrada:</label>
                                        <asp:TextBox type="date" class="form-control" ID="Txt_DataEntrada" runat="server" AutoPostBack="true" OnTextChanged="Txt_DataEntrada_TextChanged" Width="116px" ></asp:TextBox>
                                    </div>
                                </td>
                                <td style="padding-top: 20px; width:4%; padding-left: 1%">
                                     <!-- validação da data de entrada -->   

                                     <asp:CompareValidator ID="CompareValidator1" runat="server" ControlToCompare="txt_dataatual" ControlToValidate="Txt_DataEntrada" ErrorMessage="A data de entrada temde ser maior ou igual a hoje" ForeColor="Red" Operator="GreaterThanEqual" Type="Date">*</asp:CompareValidator>

                                </td>
                                <td style="width:20%"">
                                    <div class="form-group">
                                        <label for="datasaida">Data Saída:</label>
                                        <asp:TextBox type="date" class="form-control" ID="data_saida" runat="server" AutoPostBack="True" OnTextChanged="data_saida_TextChanged" Style="width:100%" />
                                    </div>
                                </td>
                                <td style="padding-top:10px; padding-left:1% ; width:4%">
                                    <!-- validação da data de saída-->     
                                    
                                    <asp:CompareValidator ID="CompareValidator2" runat="server" ControlToCompare="Txt_DataEntrada" ControlToValidate="data_saida" ErrorMessage="A data de saida tem de ser maior que a data de entrada" ForeColor="Red" Operator="GreaterThan" Type="Date">*</asp:CompareValidator>
                                    
                                </td>
                                <td style="width:6%">
                                    <div class="form-group">
                                        <label for="ndias">Dias:</label>
                                        <asp:TextBox type="text" class="form-control" style="text-align:center" ID="Txt_ndias" runat="server" ReadOnly="True" Width="100%" AutoPostBack="True" CausesValidation="True" OnTextChanged="Txt_ndias_TextChanged">0</asp:TextBox>
                                    </div>
                                </td>
                                <td style="padding-top: 20px; padding-left: 1%; width:4%" >
                                    <!-- validação do número de dias -->
                                    
                                </td>
                                <td style="width:15%">
                                    <div class="form-group">
                                        <label for="ndias">Total a Pagar:</label>
                                        <asp:TextBox class="form-control" ID="Txt_Total" runat="server" ReadOnly="True" Width="82%" AutoPostBack="True" style="text-align:center">0</asp:TextBox>
                                    </div>
                                </td>
                            </tr>
                        </table>

                        <table style="width:100%">
                            <tr>
                                <td style="width:97%">
                                    <div class="form-group">
                                        <label for="Nome">Nome:</label>
                                        <asp:TextBox class="form-control" ID="Txt_nome" Width="100%" runat="server" />
                                    </div>
                                </td>
                                <td style="padding-top: 20px; padding-left: 1%; width:3%">
                                    <!-- validação do nome -->
                                    
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="Txt_nome" ErrorMessage="O nome é obrigatorio" ForeColor="Red">*</asp:RequiredFieldValidator>
                                    
                                </td>
                            </tr>
                        </table>

                        <table style="width:97%">
                            <tr>
                                <td style="width:95%">
                                    <div class="form-group">
                                        <label for="Morada">Morada:</label>
                                        <asp:TextBox class="form-control" ID="Txt_Morada" runat="server" Height="77px" TextMode="MultiLine" />
                                    </div>
                                </td>
                            </tr>
                        </table>

                        <table style="width:100%">
                            <tr>
                                <td style="width:12%">
                                    <div class="form-group">
                                        <label for="Codpostal">Codigo Postal:</label>
                                        <asp:TextBox class="form-control" ID="Txt_CodPostal" Width="100%" runat="server" MaxLength="8" />
                                    </div>
                                </td>
                                <td style="padding-top: 20px; padding-left: 1%; width:3%">
                                    <!-- validação do código postal-->
                                    
                                </td>
                                <td style="width:40%">
                                    <div class="form-group">
                                        <label for="Cidade">Cidade:</label>
                                        <asp:TextBox class="form-control" ID="Txt_Cidade" Width="100%" runat="server" TextMode="Email" />
                                    </div>
                                </td>
                                <td style="padding-top: 20px; padding-left: 1%; width:3%"> </td>
                                <td style="width:17%">
                                    <div class="form-group">
                                        <label for="Telefone">Telefone:</label>
                                        <asp:TextBox class="form-control" ID="Txt_Telefone" Width="100%" runat="server" TextMode="Phone" MaxLength="9" />
                                    </div>
                                </td>
                                <td style="padding-top: 20px; padding-left: 1%; width:3%">
                                    <!-- validação do telefone-->

                                    <asp:CompareValidator ID="CompareValidator3" runat="server" ControlToValidate="Txt_Telefone" ErrorMessage="O telefone so pode ter digitos numericos " ForeColor="Red" Operator="DataTypeCheck" Type="Integer">*</asp:CompareValidator>

                                </td>
                            </tr>
                        </table>

                        <table style="width:100%">
                            <tr>
                                <td style="width:60%">
                                    <div class="form-group">
                                        <label for="email">Email:</label>
                                        <asp:TextBox class="form-control" ID="Txt_Email" Width="100%" runat="server" TextMode="Email" />
                                    </div>
                                </td>
                                <td style="padding-top: 20px; padding-left: 1%; width:3%">
                                    <!-- validação do email-->

                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="Txt_Email" Display="Dynamic" ErrorMessage="O formato do email esta incorreto." ForeColor="Red" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*">*</asp:RegularExpressionValidator>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="Txt_email" Display="Dynamic" ErrorMessage="O email  é obrigatorio" ForeColor="Red">*</asp:RequiredFieldValidator>

                                </td>
                                <td style="width:22%">
                                    <div class="form-group">
                                        <label for="CodigoPromocional">Código Promocional:</label>
                                        <asp:TextBox class="form-control" ID="Txt_CodigoPromocional" Width="100%" runat="server" TextMode="Phone" MaxLength="20" />
                                    </div>
                                </td>
                                <td style="padding-top: 20px; padding-left: 1%; width:3%">
                                    <!-- validação do código promocional-->

                                    <asp:CustomValidator ID="CustomValidator1" runat="server" ClientValidationFunction="Validar_codigo" ControlToValidate="Txt_CodigoPromocional" ErrorMessage="O codigo não é valido" ForeColor="Red">*</asp:CustomValidator>

                                </td>
                            </tr>
                        </table>
                        
                        <table>
                            <tr>
                                <td class="auto-style6">
                                    <br />
                                    <div style="text-align:right">
                                        <asp:Button runat="server" style="margin-right:20px" class="btn btn-warning" Text="Reservar" Width="150px" OnClick="Reservar_Click" />
                                        <asp:ValidationSummary ID="ValidationSummary1" runat="server" DisplayMode="List" ForeColor="Red" />
                                    </div>
                                </td>
                            </tr>
                        </table>

                    </div>
                </div>
            </asp:Panel>
        </div>

    </form>
</body>

