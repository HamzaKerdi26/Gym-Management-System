<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Main_Page.aspx.cs" Inherits="I3332_project.Main_Page" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">
    <title>Quantum Gym</title>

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

        .logo-image {
            display: flex;
            justify-content: center;
            align-items: center;
            padding-top: 20px;
        }

        .logo-image img {
            max-width: 100%;
            height: auto;
        }

        .main-container {
            width: 85%;
            margin: 20px auto 40px auto;
            background: radial-gradient(circle at bottom right,#000000,#57370D,#ffe998 70%);
            border-radius: 25px;
            padding: 35px;
            box-shadow: 0 0 20px rgba(0,0,0,0.4);
        }

        .title-section {
            text-align: center;
            margin-bottom: 35px;
        }

        .title-section h1 {
            font-size: 60px;
            margin: 10px 0;
            color: #000000;
            letter-spacing: 2px;
        }

        .title-section h2 {
            color: #111;
            margin: 0;
        }

        .content {
            display: flex;
            justify-content: center;
            align-items: stretch;
            gap: 30px;
            flex-wrap: wrap;
        }

        .card {
            width: 320px;
            min-height: 520px;
            background: rgba(0,0,0,0.18);
            border-radius: 20px;
            padding: 25px;
            text-align: center;
            box-shadow: 0 0 15px rgba(0,0,0,0.25);
            backdrop-filter: blur(4px);
            display: flex;
            flex-direction: column;
            justify-content: flex-start;
        }

        .card h2 {
            margin-bottom: 10px;
            color: #000000;
            font-size: 28px;
        }

        .card p {
            color: #111;
            margin-bottom: 25px;
            font-size: 16px;
        }

        .login-label {
            display: block;
            text-align: left;
            margin-bottom: 8px;
            margin-top: 10px;
            font-weight: bold;
            color: #000;
        }

        .input-field {
            width: 100%;
            padding: 12px;
            border-radius: 10px;
            border: none;
            outline: none;
            margin-bottom: 15px;
            font-size: 15px;
            background-color: rgba(255,255,255,0.9);
        }

        .input-field:focus {
            box-shadow: 0 0 8px #ffe998;
        }

        .custom-btn {
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 10px;
            font-size: 17px;
            font-weight: bold;
            cursor: pointer;
            margin-top: 10px;
            transition: 0.3s ease;
            color: #000;
            background: linear-gradient(to right,#68481e,#fffaa9,#68481e);
        }

        .custom-btn:hover {
            transform: scale(1.03);
            box-shadow: 0 0 10px rgba(255,255,255,0.4);
        }

   .image-card {
    padding: 0;
    overflow: hidden;
    display: flex;
    justify-content: center;
    align-items: center;
}

.gym-image {
    width: 100%;
    height: 100%;
    min-height: 520px;
    object-fit: cover;
    border-radius: 20px;
    display: block;
}

        @media screen and (max-width: 1100px) {

            .content {
                flex-direction: column;
                align-items: center;
            }

            .card {
                width: 90%;
                max-width: 500px;
                min-height: auto;
            }

            .title-section h1 {
                font-size: 42px;
            }
        }

    </style>

</head>

<body>

<form id="form1" runat="server">

    <!-- logo -->
    <div class="logo-image">
        <asp:Image 
            ID="Image1" 
            runat="server" 
            ImageUrl="~/logo.png"
            Width="320px" />
    </div>

    <div class="main-container">

        <!-- title -->
        <div class="title-section">
            <h2>Welcome, Quantum Family</h2>
            <h1>QUANTUM GYM</h1>
        </div>

        <div class="content">

            <!-- MEMBER CARD -->
            <div class="card">

                <h2>MEMBER PORTAL</h2>
                <p>View schedules and manage workouts</p>

                <asp:Label 
                    runat="server" 
                    Text="Username" 
                    CssClass="login-label">
                </asp:Label>

                <asp:TextBox 
                    ID="TextBoxM1" 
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
                    ID="TextBoxM2" 
                    runat="server" 
                    CssClass="input-field"
                    TextMode="Password"
                    placeholder="Enter password">
                </asp:TextBox>

                <asp:Button
                    ID="BtnLogin"
                    runat="server"
                    Text="MEMBER LOGIN"
                    CssClass="custom-btn"
                    OnClick="BtnLogin_Click" />

                <asp:Button
                    ID="BtnRegister"
                    runat="server"
                    Text="REGISTER"
                    CssClass="custom-btn"
                    PostBackUrl="MemberPage.aspx" />

            </div>

            <!-- ADMIN CARD -->
            <div class="card">

                <h2>ADMIN PORTAL</h2>
                <p>Manage members and gym data</p>

                <asp:Label 
                    runat="server" 
                    Text="Username" 
                    CssClass="login-label">
                </asp:Label>

                <asp:TextBox 
                    ID="tbxUN" 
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
                    ID="tbxPass" 
                    runat="server" 
                    CssClass="input-field"
                    TextMode="Password"
                    placeholder="Enter password">
                </asp:TextBox>

                <asp:Button
                    ID="BtnAdmin"
                    runat="server"
                    Text="ADMIN LOGIN"
                    CssClass="custom-btn"
                    OnClick="BtnAdmin_Click" />

            </div>

            <!-- IMAGE CARD -->
<div class="card image-card">

    <asp:Image
        ID="ImgTitle"
        runat="server"
        ImageUrl="~/gym.jpg"
        CssClass="gym-image" />

</div>

            </div>

        </div>

    </div>

</form>

</body>

</html>