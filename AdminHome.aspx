<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminHome.aspx.cs" Inherits="ClinicConsultation.AdminHome" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Doctor Management</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body class="bg-light">
    <form id="form1" runat="server">
        <div class="container py-4">
            <div class="card shadow-sm mb-4">
                <div class="card-header bg-primary text-white">
                    <h5 class="mb-0">Doctor Details</h5>
                </div>
                <div class="card-body">
                    <div class="row g-3">
                        <div class="col-md-6">
                            <asp:Label ID="Label1" runat="server" Text="Doctor Name" CssClass="form-label"></asp:Label>
                            <asp:TextBox ID="Txt_drName" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>
                        <div class="col-md-6">
                            <asp:Label ID="Label2" runat="server" Text="Specialization" CssClass="form-label"></asp:Label>
                            <asp:TextBox ID="Txt_DrSpec" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>
                        <div class="col-md-6">
                            <asp:Label ID="Label3" runat="server" Text="Consultation Fee" CssClass="form-label"></asp:Label>
                            <asp:TextBox ID="Txt_Dr_cf" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>
                        <div class="col-md-6">
                            <asp:Label ID="Label4" runat="server" Text="Is Active" CssClass="form-label"></asp:Label>
                            <asp:TextBox ID="Txt_isAct" runat="server" CssClass="form-control" placeholder="1 or 0"></asp:TextBox>
                        </div>
                        <div class="col-12">
                            <asp:Button ID="Btndrsmt" runat="server" OnClick="Btndrsmt_Click" Text="Submit" CssClass="btn btn-primary" />
                        </div>
                    </div>
                </div>
            </div>

            <div class="card shadow-sm">
                <div class="card-body table-responsive">
                    <asp:GridView ID="GridView1" runat="server"
                        AutoGenerateColumns="False"
                        OnSelectedIndexChanged="GridView1_SelectedIndexChanged"
                        CssClass="table table-bordered table-striped table-hover align-middle mb-0">
                        <Columns>
                            <asp:BoundField DataField="Doctor_name" HeaderText="Doctor Name" />
                            <asp:BoundField DataField="Specialization" HeaderText="Specialization" />
                            <asp:BoundField DataField="Consultation_fee" HeaderText="Consultation Fee" />
                            <asp:BoundField DataField="Is_active" HeaderText="Is Active" />
                            <asp:TemplateField HeaderText="Action">
                                <ItemTemplate>
                                    <asp:LinkButton ID="LinkButton1" runat="server" CssClass="btn btn-sm btn-outline-primary">Edit</asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </form>
</body>
</html>