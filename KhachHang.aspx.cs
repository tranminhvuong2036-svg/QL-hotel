using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using QUẢN_LÝ_HOTEL.Controllers; // Đảm bảo namespace này đúng với Project của bạn

namespace QUẢN_LÝ_HOTEL
{
    public partial class KhachHang : System.Web.UI.Page
    {
        // Khởi tạo bộ điều khiển kết nối Database
        SystemControllerr sys = new SystemControllerr();

        protected void Page_Load(object sender, EventArgs e)
        {
            // 1. Kiểm tra đăng nhập bảo mật
            if (Session["User"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadGrid();
                KiemTraPhanQuyen(); // Gọi hàm phân quyền ngay khi load trang
            }
        }

        private void KiemTraPhanQuyen()
        {
            // Giả sử khi đăng nhập bạn lưu Session["Role"] là "AD" (Admin), "NV" (Nhân viên), hoặc "KH" (Khách hàng)
            string role = Session["Role"] != null ? Session["Role"].ToString() : "KH";

            if (role == "KH")
            {
                // Nếu là khách hàng: Ẩn phần nhập liệu và nút Lưu
                pnlNhapLieu.Visible = false; // pnlNhapLieu là Panel bao quanh các TextBox MaKH, TenKH...

                // Ẩn cột "Xóa" trong GridView (thường là cột cuối cùng)
                if (gvKhachHang.Columns.Count > 0)
                {
                    // Tìm và ẩn cột có chứa nút Xóa hoặc lệnh CommandName="XoaKH"
                    foreach (DataControlField col in gvKhachHang.Columns)
                    {
                        if (col is ButtonField && ((ButtonField)col).CommandName == "XoaKH")
                        {
                            col.Visible = false;
                        }
                    }
                }

                lblThongBao.Text = "Chế độ: Chỉ xem (Khách hàng không có quyền chỉnh sửa).";
                lblThongBao.CssClass = "text-warning small";
            }
        }

        private void LoadGrid()
        {
            // Lấy toàn bộ danh sách khách hàng từ Database
            DataTable dt = sys.LayDuLieu("khach_hang");
            gvKhachHang.DataSource = dt;
            gvKhachHang.DataBind();
        }

        protected void btnLuu_Click(object sender, EventArgs e)
        {
            // Chặn thêm một lần nữa ở tầng Code-Behind để đảm bảo an toàn
            if (Session["Role"]?.ToString() == "KH") return;

            string ma = txtMaKH.Text.Trim();
            string ten = txtTenKH.Text.Trim();
            string sdt = txtSDT.Text.Trim();

            if (string.IsNullOrEmpty(ma) || string.IsNullOrEmpty(ten))
            {
                lblThongBao.Text = "Vui lòng nhập đầy đủ Mã và Tên!";
                lblThongBao.CssClass = "text-danger small";
                return;
            }

            // Câu lệnh SQL thêm khách hàng (MySQL)
            string sql = $"INSERT INTO khach_hang (MaKH, TenKH, DienThoai) VALUES ('{ma}', N'{ten}', '{sdt}')";

            try
            {
                if (sys.conn.Ghi(sql) > 0)
                {
                    ThongBao("Thêm khách hàng thành công!");
                    ResetForm();
                    LoadGrid();
                }
            }
            catch (Exception ex)
            {
                lblThongBao.Text = "Lỗi: " + ex.Message;
            }
        }

        protected void gvKhachHang_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            // Chỉ Admin hoặc Nhân viên mới được thực hiện lệnh Xóa
            if (Session["Role"]?.ToString() == "KH")
            {
                ThongBao("Bạn không có quyền xóa dữ liệu!");
                return;
            }

            if (e.CommandName == "XoaKH")
            {
                string maKH = e.CommandArgument.ToString();
                string sql = $"DELETE FROM khach_hang WHERE MaKH = '{maKH}'";

                if (sys.conn.Ghi(sql) > 0)
                {
                    ThongBao("Đã xóa khách hàng: " + maKH);
                    LoadGrid();
                }
            }
        }

        private void ResetForm()
        {
            txtMaKH.Text = "";
            txtTenKH.Text = "";
            txtSDT.Text = "";
            lblThongBao.Text = "";
        }

        private void ThongBao(string msg)
        {
            string safeMsg = msg.Replace("'", "\"");
            ScriptManager.RegisterStartupScript(this, GetType(), "alert", $"alert('{safeMsg}');", true);
        }
    }
}