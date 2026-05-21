<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SummaryPage.aspx.cs" Inherits="I3332_project.SummaryPage" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">
    <title>Quantum Gym - Summary</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 0;
            min-height: 100vh;

            font-family: Arial, sans-serif;

            background: radial-gradient(circle at top right,#57370D,#FFE998 50%);
        }

        form {
            width: 100%;
        }

        .main-container {
            width: 88%;
            max-width: 1200px;

            margin: 40px auto;

            padding: 35px;

            background: radial-gradient(circle at bottom right,
                #000000,
                #57370D,
                #ffe998 70%);

            border-radius: 25px;

            box-shadow: 0 0 20px rgba(0,0,0,0.4);
        }

        .title-section {
            text-align: center;
            margin-bottom: 30px;
        }

        .title-section h1 {
            font-size: 50px;
            color: #000;
            margin-bottom: 10px;
            letter-spacing: 2px;
        }

        .title-section h2 {
            color: #111;
            margin: 0;
        }

        .grid-wrapper {
            background: rgba(0,0,0,0.18);

            border-radius: 20px;

            padding: 25px;

            backdrop-filter: blur(4px);

            box-shadow: 0 0 15px rgba(0,0,0,0.25);

            overflow-x: auto;
        }

        .grid-style {
            width: 100%;

            border-collapse: collapse;

            overflow: hidden;

            border-radius: 15px;
        }

        .grid-style th {
            background: linear-gradient(to right,#68481e,#fffaa9,#68481e);

            color: black;

            padding: 15px;

            font-size: 16px;
            font-weight: bold;

            text-align: center;
        }

        .grid-style td {
            padding: 14px;

            text-align: center;

            background: rgba(255,255,255,0.08);

            color: #fff;

            border-bottom: 1px solid rgba(255,255,255,0.08);
        }

        .grid-style tr:hover td {
            background: rgba(255,255,255,0.14);
            transition: 0.3s;
        }

        .custom-btn {
            padding: 10px 16px;

            border: none;
            border-radius: 10px;

            cursor: pointer;

            color: #000;

            font-weight: bold;
            font-size: 14px;

            margin: 4px;

            background: linear-gradient(to right,#68481e,#fffaa9,#68481e);

            transition: 0.3s ease;
        }

        .custom-btn:hover {
            transform: scale(1.05);
            box-shadow: 0 0 10px rgba(255,255,255,0.35);
        }

        .btn-container {
            text-align: center;
            margin-top: 30px;
        }

        .back-btn {
            min-width: 260px;
            padding: 14px 18px;
            font-size: 16px;
        }

        @media screen and (max-width: 768px) {

            .main-container {
                width: 95%;
                padding: 20px;
            }

            .title-section h1 {
                font-size: 36px;
            }

            .grid-style th,
            .grid-style td {
                padding: 10px;
                font-size: 14px;
            }

            .custom-btn {
                width: 100%;
            }

        }

    </style>

</head>

<body>

<form id="form1" runat="server">

    <div class="main-container">

        <div class="title-section">
            <h1>MY PROFILE</h1>
            <h2>Manage Your Gym Experience</h2>
        </div>

        <div class="grid-wrapper">

            <asp:GridView 
                ID="gvSummary" 
                runat="server"
                AutoGenerateColumns="False"
                CssClass="grid-style">

                <Columns>

    <asp:BoundField DataField="MemberID" HeaderText="ID" />

    <asp:BoundField DataField="Name" HeaderText="Name" />

    <asp:BoundField DataField="Username" HeaderText="Username" />

    <asp:BoundField DataField="Classes" HeaderText="Selected Classes" />

    <asp:BoundField DataField="Trainers" HeaderText="Selected Trainers" />

    <asp:TemplateField HeaderText="Actions">

        <ItemTemplate>

            <asp:Button 
                ID="btnClasses"
                runat="server"
                Text="Classes"
                CssClass="custom-btn"
                OnClick="btnClasses_Click" />

            <asp:Button 
                ID="btnTrainer"
                runat="server"
                Text="Trainer"
                CssClass="custom-btn"
                OnClick="btnTrainer_Click" />

        </ItemTemplate>

    </asp:TemplateField>

</Columns>

            </asp:GridView>

        </div>

        <div class="btn-container">

            <asp:Button 
                ID="btnBack" 
                runat="server" 
                Text="BACK TO MAIN PAGE"
                CssClass="custom-btn back-btn"
                OnClick="btnBack_Click" />

        </div>

    </div>

</form>

</body>
</html>