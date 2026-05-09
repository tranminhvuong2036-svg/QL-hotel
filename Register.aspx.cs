using System;
using System.Web.UI;
using QUẢN_LÝ_HOTEL.Controllers; // Đồng bộ với Namespace dự án của bạn

namespace QUẢN_LÝ_HOTEL
{
    public partial class Register : Page
    {
        // Khởi tạo Controller xử lý logic hệ thống
        SystemControllerr sys = new SystemControllerr();

        protected void Page_Load(object sender, EventArgs e)
        {
            // Nếu khách đã đăng nhập rồi thì không cần ở trang đăng ký nữa
            if (!IsPostBack && Session["UserType"] != null)
            {
                Response.Redirect("~/Default.aspx");
            }
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            // 1. Lấy dữ liệu từ giao diện và xử lý chống lỗi SQL Injection cơ bản
            string hoTen = txtHoTen.Text.Trim();
            string sdt = txtSDT.Text.Trim();
            string cccd = txtCCCD.Text.Trim();
            string email = txtEmail.Text.Trim();
            string diaChi = txtDiaChi.Text.Trim();
            string taiKhoan = txtTaiKhoan.Text.Trim();
            string matKhau = txtMatKhau.Text.Trim();

            // 2. Kiểm tra các trường bắt buộc
            if (string.IsNullOrEmpty(hoTen) || string.IsNullOrEmpty(taiKhoan) || string.IsNullOrEmpty(matKhau))
            {
                HienThongBao("Vui lòng điền đầy đủ: Họ tên, Tài khoản và Mật khẩu!", false);
                return;
            }

            try
            {
                // 3. Kiểm tra trùng lặp thông tin quan trọng trong Database
                // Hàm này nên kiểm tra trong bảng KHACH_HANG
                if (sys.KiemTraTonTai(taiKhoan, email, cccd))
                {
                    HienThongBao("Tài khoản, Email hoặc CCCD này đã được sử dụng!", false);
                    return;
                }

                // 4. Gọi hàm đăng ký khách hàng mới từ Controller
                // Đảm bảo hàm này trong Controller sử dụng câu lệnh INSERT INTO KHACH_HANG
                bool thanhCong = sys.DangKyKhachHang(hoTen, sdt, cccd, email, diaChi, taiKhoan, matKhau);

                if (thanhCong)
                {
                    HienThongBao("Đăng ký thành công! Đang chuyển về trang Đăng nhập...", true);

                    // Vô hiệu hóa nút để tránh nhấn nhiều lần
                    btnRegister.Enabled = false;

                    // Chuyển hướng sau 2 giây để người dùng kịp đọc thông báo
                    Response.AddHeader("REFRESH", "2;URL=Login.aspx");
                }
                else
                {
                    HienThongBao("Đăng ký thất bại. Vui lòng kiểm tra lại thông tin.", false);
                }
            }
            catch (Exception ex)
            {
                // Ghi nhận lỗi chi tiết (có thể dùng log file) và báo cho người dùng
                HienThongBao("Lỗi hệ thống: " + ex.Message, false);
            }
        }

        // Hàm hỗ trợ hiển thị thông báo trực quan
        private void HienThongBao(string msg, bool isSuccess)
        {
            lblMessage.Visible = true;
            lblMessage.Text = msg;
            // Đổi màu chữ dựa trên trạng thái (Thành công = Xanh, Lỗi = Đỏ)
            lblMessage.ForeColor = isSuccess ? System.Drawing.Color.MediumSeaGreen : System.Drawing.Color.Firebrick;
        }
    }
}