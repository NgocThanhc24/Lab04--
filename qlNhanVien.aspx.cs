using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Lab04
{
    public partial class qlNhanVien : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if(!IsPostBack)
            {
                // Thêm item "Tất cả" nếu chưa có
                if (ddlPhong.Items.Count == 0)
                {
                    // DSPhong绑定在markup并 đã load; nếu cần thêm thủ công, có thể gọi DataBind()
                    ddlPhong.DataBind();
                }
                if (ddlPhong.Items.FindByValue("") == null)
                    ddlPhong.Items.Insert(0, new System.Web.UI.WebControls.ListItem("== Tất cả ==", ""));
            }
        }
        protected void btnReset_Click(object sender, EventArgs e)
        {
            ddlPhong.ClearSelection();
            if (ddlPhong.Items.Count > 0) ddlPhong.Items[0].Selected = true;
            gvNhanVien.PageIndex = 0;
            gvNhanVien.DataBind();
        }
        protected void dvInsert_ItemInserted(object sender, DetailsViewInsertedEventArgs e)
        {
            gvNhanVien.DataBind();
        }
    }
}