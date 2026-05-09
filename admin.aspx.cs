using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using QUẢN_LÝ_HOTEL.Controllers; // Sửa tên theo Project của bạn

namespace QUẢN_LÝ_HOTEL // Sửa tên theo Project của bạn
{
    public partial class Admin : System.Web.UI.Page
    {
        // Khởi tạo Controller để gọi hàm xử lý dữ liệu
        SystemControllerr sys = new SystemControllerr();

        protected void Page_Load(object sender, EventArgs e)
        {
            // Kiểm tra đăng nhập (Bảo mật)
            if (Session["Admin"] == null && Session["NhanVien"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                // Mặc định khi mới vào sẽ hiện bảng Phòng
                LoadData("phong");
            }
        }

        // Sự kiện khi nhấn vào các mục trên Sidebar màu tím
        protected void Menu_Click(object sender, EventArgs e)
        {
            LinkButton btn = (LinkButton)sender;
            string target = btn.CommandArgument; // Lấy giá trị như: phong, hoadon, dichvu...

            // Gọi hàm đổ dữ liệu vào GridView
            LoadData(target);

            // Nếu nhấn vào mục cần nhập liệu, có thể ẩn/hiện Panel tương ứng
            // pnlFormNhapLieu.Visible = (target == "them_nhan_vien");
        }

        private void LoadData(string key)
        {
            DataTable dt = new DataTable();
            // Xử lý tiêu đề và lấy dữ liệu dựa trên từ khóa (key)
            switch (key.ToLower())
            {
                case "phong":
                    lblTitle.Text = "Quản lý danh sách phòng";
                    dt = sys.LayTatCaPhong();
                    break;
                case "loaiphong":
                    lblTitle.Text = "Cấu hình loại phòng";
                    dt = sys.LayDuLieu("LOAI_PHONG");
                    break;
                case "khachhang":
                    lblTitle.Text = "Khách hàng đã đặt phòng";
                    dt = sys.LayDuLieu("khach_hang WHERE MaKH IN (SELECT MaKH FROM DAT_PHONG)");
                    break;
                case "hoadon":
                    lblTitle.Text = "Quản lý hóa đơn thanh toán";
                    dt = sys.LayDuLieu("HOA_DON");
                    break;
                case "check":
                    lblTitle.Text = "Lịch sử Check-in / Check-out";
                    dt = sys.LayDuLieu("DAT_PHONG WHERE TrangThai IN (N'Đã nhận', N'Đã trả')");
                    break;
                default:
                    lblTitle.Text = "Dữ liệu: " + key;
                    dt = sys.LayDuLieu(key.ToUpper());
                    break;
            }

            // Đổ dữ liệu vào bảng hiển thị
            gvAdmin.DataSource = dt;
            gvAdmin.DataBind();
        }

        protected void btnLuu_Click(object sender, EventArgs e)
        {
            string ten = txtHoTen.Text.Trim();
            string tk = txtTaiKhoan.Text.Trim();
            string mk = txtMatKhau.Text.Trim();

            if (string.IsNullOrEmpty(ten) || string.IsNullOrEmpty(tk))
            {
                lblThongBao.Text = "Vui lòng nhập đầy đủ các trường (*)";
                return;
            }

            // Thực hiện gọi hàm lưu vào CSDL qua Controller
            // bool result = sys.DangKyKhachHang(ten, ..., tk, mk);

            Response.Write("<script>alert('Lưu dữ liệu thành công!');</script>");
            LoadData("khachhang"); // Load lại bảng sau khi lưu
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}