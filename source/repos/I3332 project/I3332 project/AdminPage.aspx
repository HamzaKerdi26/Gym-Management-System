<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Admin_Page.aspx.cs" Inherits="I3332_project.Admin_Page" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Quantum Gym - Admin Dashboard</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="crossorigin">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <style>
        * { box-sizing: border-box; }

        body {
            margin: 0;
            padding: 0;
            min-height: 100vh;
            font-family: 'Poppins', Arial, sans-serif;
            background: radial-gradient(circle at top right,#57370D,#FFE998 50%);
        }

        form { width: 100%; }

        .main-container {
            width: 90%;
            max-width: 1300px;
            margin: 40px auto;
            background: radial-gradient(circle at bottom right, #000000, #57370D, #ffe998 70%);
            border-radius: 25px;
            padding: 35px;
            box-shadow: 0 0 20px rgba(0,0,0,0.4);
        }

        .title-section { text-align: center; margin-bottom: 35px; }

        .title-section h1 {
            font-size: 55px;
            margin: 10px 0;
            color: #251705;
            letter-spacing: 2px;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.6);
        }

        .title-section h2 {
            color: #ffffff;
            margin: 0;
            font-weight: 400;
            letter-spacing: 1px;
        }

        .section-card {
            background: rgba(0,0,0,0.25);
            border-radius: 20px;
            padding: 30px;
            backdrop-filter: blur(6px);
            box-shadow: 0 0 15px rgba(0,0,0,0.25);
        }

        .section-title {
            font-size: 34px;
            color: #ffe998;
            margin-bottom: 25px;
            text-align: center;
            font-weight: 600;
        }

        .dropdown-style {
            width: 100%;
            max-width: 320px;
            padding: 12px;
            border: none;
            border-radius: 10px;
            font-size: 16px;
            font-weight: bold;
            background: rgba(255,255,255,0.9);
            margin-bottom: 35px;
            cursor: pointer;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
        }

        .panel-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 20px;
            margin-bottom: 10px;
        }

        .input-group { margin-bottom: 5px; }

        .label-style {
            display: block;
            margin-bottom: 8px;
            color: #fff;
            font-weight: 500;
            font-size: 15px;
            letter-spacing: 0.5px;
        }

        .txt-style {
            width: 100%;
            height: 45px;
            border-radius: 10px;
            border: 2px solid transparent;
            outline: none;
            padding: 0 14px;
            font-size: 15px;
            font-family: 'Poppins', Arial, sans-serif;
            background: rgba(255,255,255,0.92);
            transition: 0.3s ease;
        }

        .txt-style:focus {
            background: #ffffff;
            border-color: #ffe998;
            box-shadow: 0 0 10px rgba(255,233,152,0.5);
        }

        .id-container {
            margin-top: 25px;
            padding-top: 20px;
            border-top: 1px solid rgba(255,255,255,0.1);
            max-width: 300px;
        }

        .button-row {
            margin-top: 35px;
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
        }

        .custom-btn {
            flex: 1;
            min-width: 160px;
            padding: 14px 20px;
            border: none;
            border-radius: 12px;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
            color: #000;
            background: linear-gradient(to right, #68481e, #fffaa9, #68481e);
            background-size: 200% auto;
            transition: 0.4s ease;
            box-shadow: 0 4px 10px rgba(0,0,0,0.2);
        }

        .custom-btn:hover {
            transform: translateY(-2px);
            background-position: right center;
            box-shadow: 0 6px 15px rgba(255,233,152,0.4);
        }

        .grid-wrapper {
            margin-top: 35px;
            overflow-x: auto;
            background: rgba(0,0,0,0.25);
            border-radius: 20px;
            padding: 20px;
        }

        .grid-style {
            width: 100%;
            border-collapse: collapse;
            border-radius: 15px;
            overflow: hidden;
        }

        .grid-style th {
            background: linear-gradient(to right, #68481e, #fffaa9, #68481e);
            color: black;
            padding: 16px;
            font-size: 15px;
            font-weight: 600;
            text-align: center;
        }

        .grid-style td {
            padding: 14px;
            text-align: center;
            background: rgba(255,255,255,0.06);
            color: #fff;
            border-bottom: 1px solid rgba(255,255,255,0.05);
        }

        .grid-style tr:hover td {
            background: rgba(255,255,255,0.12);
            transition: 0.2s;
        }

        @media screen and (max-width: 768px) {
            .main-container { width: 95%; padding: 20px; margin: 20px auto; }
            .title-section h1 { font-size: 35px; }
            .title-section h2 { font-size: 18px; }
            .section-title { font-size: 26px; }
            .button-row { flex-direction: column; }
            .custom-btn { width: 100%; }
            .id-container { max-width: 100%; }
            .grid-style th, .grid-style td { font-size: 13px; padding: 10px; }
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

<div class="main-container">

    <div class="title-section">
        <h2>Quantum Gym Control Panel</h2>
        <h1>ADMIN DASHBOARD</h1>
    </div>

    <div class="section-card">

        <h2 class="section-title">MANAGE DATABASE</h2>

        <asp:DropDownList ID="ddlTables" runat="server" CssClass="dropdown-style"
            AutoPostBack="True" OnSelectedIndexChanged="ddlTables_SelectedIndexChanged">

            <asp:ListItem Text="Members" Value="Member" />
            <asp:ListItem Text="Trainers" Value="Trainer" />
            <asp:ListItem Text="Classes" Value="Classes" />
        </asp:DropDownList>

        <div class="panel-container">

            <!-- MEMBER -->
            <asp:Panel ID="pnlMember" runat="server" CssClass="panel-grid">
                <div class="input-group">
                    <label class="label-style">Name</label>
                    <asp:TextBox ID="txtMemberName" runat="server" CssClass="txt-style" />
                </div>

                <div class="input-group">
                    <label class="label-style">Username</label>
                    <asp:TextBox ID="txtMemberUsername" runat="server" CssClass="txt-style" />
                </div>

                <div class="input-group">
                    <label class="label-style">Password</label>
                    <asp:TextBox ID="txtMemberPassword" runat="server" CssClass="txt-style" TextMode="Password" />
                </div>

                <div class="input-group">
                    <label class="label-style">Age</label>
                    <asp:TextBox ID="txtMemberAge" runat="server" CssClass="txt-style" TextMode="Number" />
                </div>

                <div class="input-group">
                    <label class="label-style">Email</label>
                    <asp:TextBox ID="txtMemberEmail" runat="server" CssClass="txt-style" TextMode="Email" />
                </div>

                <div class="input-group">
                    <label class="label-style">Phone</label>
                    <asp:TextBox ID="txtMemberPhone" runat="server" CssClass="txt-style" TextMode="Phone" />
                </div>

                <div class="input-group">
                    <label class="label-style">Gender</label>
                    <asp:TextBox ID="txtMemberGender" runat="server" CssClass="txt-style" />
                </div>
            </asp:Panel>

            <!-- TRAINER -->
            <asp:Panel ID="pnlTrainer" runat="server" Visible="false" CssClass="panel-grid">
                <div class="input-group">
                    <label class="label-style">Name</label>
                    <asp:TextBox ID="txtTrainerName" runat="server" CssClass="txt-style" />
                </div>

                <div class="input-group">
                    <label class="label-style">Gender</label>
                    <asp:TextBox ID="txtTrainerGender" runat="server" CssClass="txt-style" />
                </div>

                <div class="input-group">
                    <label class="label-style">Phone</label>
                    <asp:TextBox ID="txtTrainerPhone" runat="server" CssClass="txt-style" TextMode="Phone" />
                </div>

                <div class="input-group">
                    <label class="label-style">Age</label>
                    <asp:TextBox ID="txtTrainerAge" runat="server" CssClass="txt-style" TextMode="Number" />
                </div>

                <div class="input-group">
                    <label class="label-style">Subscription</label>
                    <asp:TextBox ID="txtTrainerSubscription" runat="server" CssClass="txt-style" />
                </div>

                <div class="input-group">
                    <label class="label-style">Training Time</label>
                    <asp:TextBox ID="txtTrainerTrainingTime" runat="server" CssClass="txt-style" />
                </div>
            </asp:Panel>

            <!-- CLASS -->
            <asp:Panel ID="pnlClass" runat="server" Visible="false" CssClass="panel-grid">
                <div class="input-group">
                    <label class="label-style">Class Name</label>
                    <asp:TextBox ID="txtClassName" runat="server" CssClass="txt-style" />
                </div>

                <div class="input-group">
                    <label class="label-style">Date</label>
                    <asp:TextBox ID="txtClassDate" runat="server" CssClass="txt-style" TextMode="Date" />
                </div>

                <div class="input-group">
                    <label class="label-style">Start Time</label>
                    <asp:TextBox ID="txtStartTime" runat="server" CssClass="txt-style" TextMode="Time" />
                </div>

                <div class="input-group">
                    <label class="label-style">End Time</label>
                    <asp:TextBox ID="txtEndTime" runat="server" CssClass="txt-style" TextMode="Time" />
                </div>
            </asp:Panel>

        </div>

        <div class="id-container input-group">
            <label class="label-style">Record ID</label>
            <asp:TextBox ID="txtID" runat="server" CssClass="txt-style" TextMode="Number" />
        </div>

        <div class="button-row">
            <asp:Button ID="btnLoad" runat="server" Text="LOAD DATA" CssClass="custom-btn" OnClick="btnLoad_Click" />
            <asp:Button ID="btnInsert" runat="server" Text="INSERT" CssClass="custom-btn" OnClick="btnInsert_Click" />
            <asp:Button ID="btnUpdate" runat="server" Text="UPDATE" CssClass="custom-btn" OnClick="btnUpdate_Click" />
            <asp:Button ID="btnDelete" runat="server" Text="DELETE" CssClass="custom-btn" OnClick="btnDelete_Click" />
            <asp:Button ID="btnAssignTrainer" runat="server" Text="ASSIGN TRAINER" CssClass="custom-btn" OnClick="btnAssignTrainer_Click" />

            <asp:Button 
    ID="btnBackMain" 
    runat="server" 
    Text="BACK TO MAIN"
    CssClass="custom-btn"
    OnClick="btnBackMain_Click" />
        </div>

        <div class="grid-wrapper">
            <asp:GridView ID="GridView1" runat="server" CssClass="grid-style"
                AutoGenerateSelectButton="True"
                OnSelectedIndexChanged="GridView1_SelectedIndexChanged">
            </asp:GridView>
        </div>

    </div>
</div>

</form>
</body>
</html>