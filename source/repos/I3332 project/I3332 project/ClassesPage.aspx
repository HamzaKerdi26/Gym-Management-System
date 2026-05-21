<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ClassesPage.aspx.cs" Inherits="I3332_project.ClassesPage" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">
    <title>Quantum Gym - Classes</title>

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

        .custom-grid {
            width: 100%;
            border-collapse: collapse;
            overflow: hidden;
            border-radius: 15px;
        }

        .custom-grid th {
            background: linear-gradient(to right,#68481e,#fffaa9,#68481e);

            color: black;
            padding: 15px;

            font-size: 16px;
            font-weight: bold;

            text-align: center;
        }

        .custom-grid td {
            padding: 14px;
            text-align: center;

            background: rgba(255,255,255,0.08);
            color: #fff;

            border-bottom: 1px solid rgba(255,255,255,0.08);
        }

        .custom-grid tr:hover td {
            background: rgba(255,255,255,0.14);
            transition: 0.3s;
        }

        input[type="checkbox"] {
            transform: scale(1.2);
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
            min-width: 230px;
            padding: 14px 18px;

            border: none;
            border-radius: 12px;

            font-size: 16px;
            font-weight: bold;

            cursor: pointer;

            color: #000;

            background: linear-gradient(to right,#68481e,#fffaa9,#68481e);

            transition: 0.3s ease;
        }

        .custom-btn:hover {
            transform: scale(1.05);
            box-shadow: 0 0 12px rgba(255,255,255,0.35);
        }

        @media screen and (max-width: 768px) {

            .main-container {
                width: 95%;
                padding: 20px;
            }

            .title-section h1 {
                font-size: 36px;
            }

            .custom-grid th,
            .custom-grid td {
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
            <h1>CLASSES</h1>
            <h2>Select Your Preferred Classes</h2>
        </div>

        <div class="grid-wrapper">

            <asp:GridView 
                ID="GridView1" 
                runat="server"
                AutoGenerateColumns="False"
                DataKeyNames="ClassID"
                CssClass="custom-grid">

                <Columns>

                    <asp:BoundField DataField="ClassID" HeaderText="ID" />

                    <asp:BoundField DataField="Name" HeaderText="Class Name" />

                    <asp:BoundField DataField="Date" HeaderText="Date" />

                    <asp:BoundField DataField="StartTime" HeaderText="Start Time" />

                    <asp:BoundField DataField="EndTime" HeaderText="End Time" />

                    <asp:TemplateField HeaderText="Select">

                        <ItemTemplate>

                            <asp:CheckBox 
                                ID="chkSelect" 
                                runat="server"
                                Checked='<%# Convert.ToBoolean(Eval("IsSelected")) %>' />

                        </ItemTemplate>

                    </asp:TemplateField>

                </Columns>

            </asp:GridView>

        </div>

        <div class="btn-group">

            <asp:Button 
                ID="btnAssign" 
                runat="server" 
                Text="ASSIGN & NEXT →"
                CssClass="custom-btn"
                OnClick="btnAssign_Click" />

            <asp:Button 
                ID="btnBackSummary" 
                runat="server" 
                Text="← Cancel"
                CssClass="custom-btn"
                OnClick="btnBackSummary_Click" />

        </div>

    </div>

</form>

</body>
</html>