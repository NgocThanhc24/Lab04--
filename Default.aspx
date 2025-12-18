<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Lab04.Default" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <meta charset="utf-8" />
    <title>DEMO QUẢN LÝ NHÂN VIÊN</title>
    <style>
        body { font-family: Arial, sans-serif; }
        .container { width: 80%; margin: 20px auto; text-align: center; }
        .box {
            display: inline-block;
            border: 1px solid #ccc;
            padding: 18px;
            margin-top: 20px;
            text-align: left;
            box-shadow: 0 0 4px rgba(0,0,0,0.05);
        }
        .box a { display:block; margin:8px 0; font-weight: bold; text-decoration: none; color: #1a4f8a; }
        .box img.icon { width:24px; vertical-align:middle; margin-right:8px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h1>DEMO QUẢN LÝ NHÂN VIÊN</h1>
            <hr />
            <div class="box">
                <div style="font-weight:bold; margin-bottom:8px;">Chức năng</div>
                <div>
                    <a href="qlNhanVien.aspx">
                        <img class="icon" alt="icon" />
                        Quản lý nhân viên
                    </a>
                    <a href="qlPhongBan.aspx">
                        <img class="icon" src="data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAABAAAAAQC..." alt="icon" />
                        Quản lý phòng ban
                    </a>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
