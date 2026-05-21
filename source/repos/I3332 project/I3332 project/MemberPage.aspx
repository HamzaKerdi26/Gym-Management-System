<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Member_Form.aspx.cs" Inherits="I3332_project.Member_Form" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">
    <title>Quantum Gym - Register</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 0;
            min-height: 100vh;
            background: radial-gradient(circle at top right,#57370D,#FFE998 50%);
            font-family: Arial, sans-serif;
        }

        form {
            width: 100%;
        }

        .main-container {
            width: 85%;
            max-width: 700px;
            margin: 40px auto;
            background: radial-gradient(circle at bottom right,#000000,#57370D,#ffe998 70%);
            border-radius: 25px;
            padding: 35px;
            box-shadow: 0 0 20px rgba(0,0,0,0.4);
        }

        .card {
            background: rgba(0,0,0,0.18);
            border-radius: 20px;
            padding: 35px;
            backdrop-filter: blur(4px);
            box-shadow: 0 0 15px rgba(0,0,0,0.25);
        }

        .title-section {
            text-align: center;
            margin-bottom: 30px;
        }

        .title-section h1 {
            font-size: 42px;
            color: #000;
            margin-bottom: 10px;
            letter-spacing: 1px;
        }

        .title-section h2 {
            color: #111;
            margin: 0;
            font-size: 20px;
        }

        .login-label {
            display: block;
            margin-bottom: 8px;
            margin-top: 15px;
            font-weight: bold;
            color: #000;
            font-size: 16px;
        }

        .input-field {
            width: 100%;
            padding: 12px;
            border-radius: 10px;
            border: none;
            outline: none;
            font-size: 15px;
            background-color: rgba(255,255,255,0.92);
            transition: 0.3s;
        }

        .input-field:focus {
            box-shadow: 0 0 8px #ffe998;
        }

        .gender-container {
            margin-top: 10px;
            margin-bottom: 20px;
        }

        .gender-container table {
        }

        .gender-container td {
            padding-right: 20px;
            color: #000;
            font-weight: bold;
            font-size: 16px;
        }

        .custom-btn {
            width: 100%;
            padding: 13px;
            border: none;
            border-radius: 10px;
            font-size: 17px;
            font-weight: bold;
            cursor: pointer;
            margin-top: 15px;
            color: #000;
            transition: 0.3s ease;
            background: linear-gradient(to right,#68481e,#fffaa9,#68481e);
        }

        .custom-btn:hover {
            transform: scale(1.03);
            box-shadow: 0 0 10px rgba(255,255,255,0.4);
        }

        @media screen and (max-width: 768px) {

            .main-container {
                width: 92%;
                padding: 20px;
            }

            .card {
                padding: 25px;
            }

            .title-section h1 {
                font-size: 32px;
            }

        }

    </style>

</head>

<body>

<form id="form1" runat="server">

    <div class="main-container">

        <div class="card">

            <div class="title-section">
                <h1>REGISTER MEMBER</h1>
                <h2>Join Quantum Gym Family</h2>
            </div>

            <asp:Label 
                runat="server" 
                Text="Username" 
                CssClass="login-label">
            </asp:Label>

            <asp:TextBox 
                ID="txtUsername" 
                runat="server" 
                CssClass="input-field"
                placeholder="Enter username">
            </asp:TextBox>

            <asp:Label 
                runat="server" 
                Text="Password" 
                CssClass="login-label">
            </asp:Label>

            <asp:TextBox 
                ID="txtPassword" 
                runat="server" 
                TextMode="Password"
                CssClass="input-field"
                placeholder="Enter password">
            </asp:TextBox>

            <asp:Label 
                runat="server" 
                Text="Full Name" 
                CssClass="login-label">
            </asp:Label>

            <asp:TextBox 
                ID="txtName" 
                runat="server" 
                CssClass="input-field"
                placeholder="Enter full name">
            </asp:TextBox>

            <asp:Label 
                runat="server" 
                Text="Age" 
                CssClass="login-label">
            </asp:Label>

            <asp:TextBox 
                ID="txtAge" 
                runat="server" 
                CssClass="input-field"
                placeholder="Enter age">
            </asp:TextBox>

            <asp:Label 
                runat="server" 
                Text="Email" 
                CssClass="login-label">
            </asp:Label>

            <asp:TextBox 
                ID="txtEmail" 
                runat="server" 
                CssClass="input-field"
                placeholder="Enter email">
            </asp:TextBox>

            <asp:Label 
                runat="server" 
                Text="Phone" 
                CssClass="login-label">
            </asp:Label>

            <asp:TextBox 
                ID="txtPhone" 
                runat="server" 
                CssClass="input-field"
                placeholder="Enter phone number">
            </asp:TextBox>

            <asp:Label 
                runat="server" 
                Text="Gender" 
                CssClass="login-label">
            </asp:Label>

            <div class="gender-container">

                <asp:RadioButtonList 
                    ID="rblGender" 
                    runat="server" 
                    RepeatDirection="Horizontal" Height="40px" Width="457px">

                    <asp:ListItem Text="Male" Value="Male" />
                    <asp:ListItem Text="Female" Value="Female" />

                </asp:RadioButtonList>

            </div>

            <asp:Button 
                ID="btnInsert" 
                runat="server"
                Text="REGISTER"
                CssClass="custom-btn"
                OnClick="btnInsert_Click" />

            <asp:Button 
                ID="btnBack" 
                runat="server"
                Text="BACK TO MAIN PAGE"
                CssClass="custom-btn"
                OnClick="btnBack_Click" />

        </div>

    </div>

</form>

</body>
</html>