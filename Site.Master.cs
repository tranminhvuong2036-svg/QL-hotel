using System;
using System.Web;
using System.Web.UI;

namespace QUẢN_LÝ_HOTEL
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // 1. Hiển thị tên người dùng đã đăng nhập
                if (Session["UserName"] != null)
                {
                    lblUserName.Text = "Xin chào, " + Session["UserName"].ToString();
                    btnLogout.Visible = true; // Hiện nút đăng xuất
                }
                else
                {
                    lblUserName.Text = "Khách";
                    btnLogout.Visible = false; // Ẩn nút đăng xuất nếu chưa login
                }

                // 2. PHÂN QUYỀN MENU
                KiemTraPhanQuyenMenu();
            }
        }

        private void KiemTraPhanQuyenMenu()
        {
            // Lấy UserType từ Session, mặc định là KH (Khách hàng)
            string userType = Session["UserType"] != null ? Session["UserType"].ToString() : "KH";

            // Nếu là Khách hàng (KH), ẩn TOÀN BỘ các mục dành cho nhân viên
            if (userType == "KH")
            {
                // Các mục bạn đã viết
                if (lnkQuanLyNhanVien != null) lnkQuanLyNhanVien.Visible = false;
                if (lnkQuanLyPhong != null) lnkQuanLyPhong.Visible = false;
                if (lnkBaoCao != null) lnkBaoCao.Visible = false;
                if (lnkKhachHang != null) lnkKhachHang.Visible = false;

                // CẬP NHẬT THÊM: Ẩn các mục mới vừa thêm vào Site.Master
                if (lnkBooking != null) lnkBooking.Visible = false;
                if (lnkCheckInOut != null) lnkCheckInOut.Visible = false;
                if (lnkDichVu != null) lnkDichVu.Visible = false;
                if (lnkHoaDon != null) lnkHoaDon.Visible = false;
            }
            else if (userType == "NV")
            {
                // Nếu là Nhân viên, đảm bảo tất cả đều hiện lên
                if (lnkBooking != null) lnkBooking.Visible = true;
                if (lnkCheckInOut != null) lnkCheckInOut.Visible = true;
                if (lnkHoaDon != null) lnkHoaDon.Visible = true;
                // ... tương tự cho các mục khác nếu cần thiết
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            // Xóa sạch Session và thoát hệ thống
            Session.Clear();
            Session.Abandon();

            // Xóa cookie để đảm bảo an toàn tuyệt đối
            if (Request.Cookies["ASP.NET_SessionId"] != null)
            {
                Response.Cookies["ASP.NET_SessionId"].Value = string.Empty;
                Response.Cookies["ASP.NET_SessionId"].Expires = DateTime.Now.AddMonths(-1);
            }

            // Thoát xong thì đẩy về trang Login
            Response.Redirect("~/Login.aspx");
        }
    }
}