<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="ClinicConsultation.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login - Clinic Consultation System</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        body {
            min-height: 100vh;
            margin: 0;
            background: linear-gradient(135deg, #e6f4f1 0%, #f0f5f9 55%, #e0f2fe 100%);
            color: #1e293b;
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .login-wrapper {
            width: 100%;
            max-width: 420px;
        }

        .login-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            box-shadow: 0 12px 30px rgba(15, 23, 42, 0.08);
            overflow: hidden;
        }

        .login-header {
            background: linear-gradient(135deg, #0f766e, #0284c7);
            color: #ffffff;
            padding: 24px 24px 20px;
            text-align: center;
        }

        .login-header h1 {
            font-size: 1.35rem;
            font-weight: 600;
            margin: 0;
        }

        .login-header p {
            font-size: 0.85rem;
            margin: 5px 0 0;
            opacity: 0.9;
        }

        .login-body {
            padding: 24px;
        }

        .form-label-custom {
            font-size: 0.85rem;
            font-weight: 600;
            color: #334155;
            margin-bottom: 6px;
            display: block;
        }

        .form-control {
            padding: 10px 12px;
            border-radius: 8px;
            border-color: #cbd5e1;
            background-color: #f8fafc;
            font-size: 0.95rem;
        }

        .form-control:focus {
            background-color: #ffffff;
            border-color: #0284c7;
            box-shadow: 0 0 0 3px rgba(2, 132, 199, 0.15);
        }

        .btn-login-submit {
            background: linear-gradient(135deg, #0d9488, #0284c7);
            border: none;
            color: #ffffff;
            font-weight: 600;
            padding: 10px 16px;
            border-radius: 8px;
            font-size: 0.95rem;
            transition: opacity 0.2s ease, box-shadow 0.2s ease;
        }

        .btn-login-submit:hover {
            color: #ffffff;
            opacity: 0.95;
            box-shadow: 0 6px 14px rgba(2, 132, 199, 0.25);
        }

        .status-msg {
            display: block;
            margin-top: 14px;
            text-align: center;
            font-size: 0.88rem;
            font-weight: 600;
            color: #dc2626;
        }

        .status-msg:empty {
            display: none;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server" class="login-wrapper">
        <div class="login-card">
            <div class="login-header">
                <h1>Clinic Consultation System</h1>
                <p>Sign in to Doctor or Front Desk portal</p>
            </div>

            <div class="login-body">
                <div class="mb-3">
                    <asp:Label ID="Label1" runat="server" Text="User Name" CssClass="form-label-custom"></asp:Label>
                    <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Enter user name"></asp:TextBox>
                </div>

                <div class="mb-4">
                    <asp:Label ID="Label2" runat="server" Text="Password" CssClass="form-label-custom"></asp:Label>
                    <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Enter password"></asp:TextBox>
                </div>

                <asp:Button ID="btnLogin" runat="server" OnClick="btnLogin_Click" Text="Submit" CssClass="btn btn-login-submit w-100" />

                <asp:Label ID="lblMessage" runat="server" CssClass="status-msg"></asp:Label>
            </div>
        </div>
    </form>
</body>
</html>