<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AssignTrainer.aspx.cs" Inherits="I3332_project.AssignTrainer" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Quantum Gym - Assign Trainer</title>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <style>

        * {
            box-sizing: border-box;
            font-family: 'Poppins', Arial, sans-serif;
        }

        body {
            margin: 0;
            padding: 0;
            min-height: 100vh;
            background: radial-gradient(circle at top right,#57370D,#FFE998 50%);
        }

        form {
            width: 100%;
        }

        .main-container {
            width: 90%;
            max-width: 1200px;
            margin: 40px auto;
            padding: 35px;

            background: radial-gradient(circle at bottom right,#000,#57370D,#ffe998 70%);
            border-radius: 25px;
            box-shadow: 0 0 25px rgba(0,0,0,0.5);
        }

        .title-section {
            text-align: center;
            margin-bottom: 30px;
        }

        .title-section h1 {
            font-size: 48px;
            margin: 0;
            color: #ffe998;
            letter-spacing: 2px;
        }

        .title-section h2 {
            margin-top: 8px;
            color: #ffffff;
            font-weight: 400;
            letter-spacing: 1px;
        }

        .grid-wrapper {
            background: rgba(0,0,0,0.25);
            border-radius: 20px;
            padding: 20px;
            overflow-x: auto;
            box-shadow: 0 0 15px rgba(0,0,0,0.3);
        }

        .custom-grid {
            width: 100%;
            border-collapse: collapse;
            border-radius: 15px;
            overflow: hidden;
        }

        .custom-grid th {
            background: linear-gradient(to right,#68481e,#fffaa9,#68481e);
            color: black;
            padding: 14px;
            font-size: 15px;
            text-align: center;
        }

        .custom-grid td {
            padding: 12px;
            text-align: center;
            background: rgba(255,255,255,0.08);
            color: #fff;
            border-bottom: 1px solid rgba(255,255,255,0.08);
        }

        .custom-grid tr:hover td {
            background: rgba(255,255,255,0.15);
            transition: 0.2s;
        }

        input[type="checkbox"] {
            transform: scale(1.3);
            accent-color: #ffe998;
            cursor: pointer;
        }

        .btn-group {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 30px;
            flex-wrap: wrap;
        }

        .custom-btn {
            min-width: 220px;
            padding: 14px 18px;
            border: none;
            border-radius: 12px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            color: #000;

            background: linear-gradient(to right,#68481e,#fffaa9,#68481e);
            transition: 0.3s ease;
            box-shadow: 0 4px 12px rgba(0,0,0,0.3);
        }

        .custom-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 18px rgba(255,233,152,0.4);
        }

        @media screen and (max-width: 768px) {

            .main-container {
                width: 95%;
                padding: 20px;
            }

            .title-section h1 {
                font-size: 32px;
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
            <h1>ASSIGN TRAINER</h1>
            <h2>Select Classes For Trainer</h2>
        </div>

        <div class="grid-wrapper">

            <asp:GridView ID="GridView1" runat="server"
                AutoGenerateColumns="False"
                DataKeyNames="ClassID"
                CssClass="custom-grid">

                <Columns>

                    <asp:BoundField DataField="ClassID" HeaderText="ID" />
                    <asp:BoundField DataField="Name" HeaderText="Class Name" />
                    <asp:BoundField DataField="Date" HeaderText="Date" />
                    <asp:BoundField DataField="StartTime" HeaderText="Start Time" />
                    <asp:BoundField DataField="EndTime" HeaderText="End Time" />

                    <asp:TemplateField HeaderText="Assign">
                        <ItemTemplate>
                            <asp:CheckBox ID="chkSelect" runat="server"
                                Checked='<%# Convert.ToBoolean(Eval("IsSelected")) %>' />
                        </ItemTemplate>
                    </asp:TemplateField>

                </Columns>

            </asp:GridView>

        </div>

        <div class="btn-group">

            <asp:Button ID="btnAssign" runat="server"
                Text="ASSIGN CLASSES"
                CssClass="custom-btn"
                OnClick="btnAssign_Click" />

            <asp:Button ID="btnBack" runat="server"
                Text="BACK"
                CssClass="custom-btn"
                OnClick="btnBack_Click" />

        </div>

    </div>

</form>

</body>
</html>