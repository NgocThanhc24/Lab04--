<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="qlNhanVien.aspx.cs" Inherits="Lab04.qlNhanVien" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <meta charset="utf-8" />
    <title>Quản lý Nhân Viên</title>
    <style>
        body { font-family: Arial, sans-serif; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <h2>Quản lý Nhân Viên</h2>

        <!-- DataSource cho Phòng (dùng cho dropdown) -->
        <asp:SqlDataSource ID="DSPhong" runat="server"
            ConnectionString="<%$ ConnectionStrings:QLNhanVienConnectionString %>"
            SelectCommand="SELECT MaPhong, TenPhong FROM Phong ORDER BY TenPhong">
        </asp:SqlDataSource>

        Chọn phòng:
        <asp:DropDownList ID="ddlPhong" runat="server" DataSourceID="DSPhong" DataTextField="TenPhong" DataValueField="MaPhong" AutoPostBack="true">
            <asp:ListItem Value="">== Tất cả ==</asp:ListItem>
        </asp:DropDownList>

        &nbsp;<asp:Button ID="btnReset" runat="server" Text="Hiện tất cả" OnClick="btnReset_Click" />

        <!-- DataSource cho NhanVien (trả về TenPhong bằng JOIN) -->
        <asp:SqlDataSource ID="DSNhanVien" runat="server"
            ConnectionString="<%$ ConnectionStrings:QLNhanVienConnectionString %>"
            SelectCommand="SELECT N.MaNV, N.HoNV, N.TenNV, N.PHAI, N.NgaySinh, N.NoiSinh, N.MaPhong, P.TenPhong
                           FROM NhanVien N LEFT JOIN Phong P ON N.MaPhong = P.MaPhong
                           WHERE (@MaPhong IS NULL OR N.MaPhong = @MaPhong)
                           ORDER BY N.MaNV"
            InsertCommand="INSERT INTO NhanVien (HoNV, TenNV, PHAI, NgaySinh, NoiSinh, MaPhong) VALUES (@HoNV, @TenNV, @PHAI, @NgaySinh, @NoiSinh, @MaPhong)"
            UpdateCommand="UPDATE NhanVien SET HoNV=@HoNV, TenNV=@TenNV, PHAI=@PHAI, NgaySinh=@NgaySinh, NoiSinh=@NoiSinh, MaPhong=@MaPhong WHERE MaNV=@MaNV"
            DeleteCommand="DELETE FROM NhanVien WHERE MaNV=@MaNV">
            <SelectParameters>
                <asp:ControlParameter Name="MaPhong" ControlID="ddlPhong" PropertyName="SelectedValue" Type="Int32" ConvertEmptyStringToNull="true" />
            </SelectParameters>

            <InsertParameters>
                <asp:Parameter Name="HoNV" Type="String" />
                <asp:Parameter Name="TenNV" Type="String" />
                <asp:Parameter Name="PHAI" Type="Boolean" />
                <asp:Parameter Name="NgaySinh" Type="DateTime" />
                <asp:Parameter Name="NoiSinh" Type="String" />
                <asp:ControlParameter Name="MaPhong" ControlID="ddlInsertPhong" PropertyName="SelectedValue" Type="Int32" ConvertEmptyStringToNull="true" />
            </InsertParameters>

            <UpdateParameters>
                <asp:Parameter Name="HoNV" Type="String" />
                <asp:Parameter Name="TenNV" Type="String" />
                <asp:Parameter Name="PHAI" Type="Boolean" />
                <asp:Parameter Name="NgaySinh" Type="DateTime" />
                <asp:Parameter Name="NoiSinh" Type="String" />
                <asp:Parameter Name="MaPhong" Type="Int32" />
                <asp:Parameter Name="MaNV" Type="Int32" />
            </UpdateParameters>

            <DeleteParameters>
                <asp:Parameter Name="MaNV" Type="Int32" />
            </DeleteParameters>
        </asp:SqlDataSource>

        <asp:GridView ID="gvNhanVien" runat="server" DataSourceID="DSNhanVien" AutoGenerateColumns="False"
            DataKeyNames="MaNV" AllowPaging="True" PageSize="8" AllowSorting="True" CellPadding="4" ForeColor="#333333" GridLines="None">
            <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
            <Columns>
                <asp:BoundField DataField="MaNV" HeaderText="Mã NV" ReadOnly="True" />
                <asp:BoundField DataField="HoNV" HeaderText="Họ" />
                <asp:BoundField DataField="TenNV" HeaderText="Tên" />
                <asp:CheckBoxField DataField="PHAI" HeaderText="Phái" />
                <asp:BoundField DataField="NgaySinh" HeaderText="Ngày sinh" DataFormatString="{0:yyyy-MM-dd}" />
                <asp:BoundField DataField="NoiSinh" HeaderText="Nơi sinh" />

                <asp:TemplateField HeaderText="Phòng">
                    <ItemTemplate>
                        <%# Eval("TenPhong") %>
                    </ItemTemplate>
                    <EditItemTemplate>
                        <asp:DropDownList ID="ddlEditPhong" runat="server" DataSourceID="DSPhong" DataTextField="TenPhong" DataValueField="MaPhong"
                            SelectedValue='<%# Bind("MaPhong") %>'></asp:DropDownList>
                    </EditItemTemplate>
                </asp:TemplateField>

                <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" ShowSelectButton="True" />
            </Columns>
            <EditRowStyle BackColor="#999999" />
            <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
            <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
            <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
            <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
            <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
        </asp:GridView>

        <h3>Thêm nhân viên mới</h3>
        <asp:DetailsView ID="dvInsert" runat="server" DataSourceID="DSNhanVien" AutoGenerateRows="False" DefaultMode="Insert" OnItemInserted="dvInsert_ItemInserted">
            <Fields>
                <asp:BoundField DataField="HoNV" HeaderText="Họ" />
                <asp:BoundField DataField="TenNV" HeaderText="Tên" />
                <asp:CheckBoxField DataField="PHAI" HeaderText="Phái" />
                <asp:BoundField DataField="NgaySinh" HeaderText="Ngày sinh" DataFormatString="{0:yyyy-MM-dd}" />
                <asp:BoundField DataField="NoiSinh" HeaderText="Nơi sinh" />
                <asp:TemplateField HeaderText="Phòng">
                    <InsertItemTemplate>
                        <asp:DropDownList ID="ddlInsertPhong" runat="server" DataSourceID="DSPhong" DataTextField="TenPhong" DataValueField="MaPhong"></asp:DropDownList>
                    </InsertItemTemplate>
                </asp:TemplateField>
                <asp:ButtonField ButtonType="Button" CommandName="Insert" Text="Thêm" />
            </Fields>
        </asp:DetailsView>

    </form>
</body>
</html>