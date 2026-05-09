using System;
using System.Data;
using System.Web.UI;
using QUẢN_LÝ_HOTEL.DataAccess;

namespace QUẢN_LÝ_HOTEL
{
    public partial class Login : Page
    {
        // Khởi tạo lớp truy cập dữ liệu
        CDataAccess db = new CDataAccess();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                GenerateCustomerCode();
                mvAuth.ActiveViewIndex = 0; // Mặc định hiển thị View Đăng nhập
            }
        }

        private void GenerateCustomerCode()
        {
            // Tạo mã khách hàng tự động dựa trên thời gian
            txtRegMaKH.Text = "KH" + DateTime.Now.ToString("HHmmss");
        }

        // --- ĐIỀU HƯỚNG GIỮA CÁC VIEW ---
        protected void btnGoRegister_Click(object sender, EventArgs e) { mvAuth.ActiveViewIndex = 1; }
        protected void btnBackLogin_Click(object sender, EventArgs e) { mvAuth.ActiveViewIndex = 0; }
        protected void btnGoForgot_Click(object sender, EventArgs e) { mvAuth.ActiveViewIndex = 2; }

        // --- XỬ LÝ ĐĂNG NHẬP ---
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string u = txtLoginUser.Text.Trim().Replace("'", "''");
            string p = txtLoginPass.Text.Trim().Replace("'", "''");

            if (string.IsNullOrEmpty(u) || string.IsNullOrEmpty(p))
            {
                ShowAlert("Vui lòng nhập đầy đủ tài khoản và mật khẩu!");
                return;
            }

            bool loginSuccess = false;
            string targetUrl = "~/Default.aspx"; // ĐẶT MẶC ĐỊNH LÀ TRANG CHỦ TỔNG QUAN

            try
            {
                // 1. Kiểm tra bảng nhan_vien
                string sqlNV = $"SELECT MaNV, TenNV FROM nhan_vien WHERE TaiKhoan='{u}' AND MatKhau='{p}'";
                DataTable dtNV = db.Doc(sqlNV);

                if (dtNV != null && dtNV.Rows.Count > 0)
                {
                    Session["MaNV"] = dtNV.Rows[0]["MaNV"].ToString();
                    Session["UserName"] = dtNV.Rows[0]["TenNV"].ToString();
                    Session["UserType"] = "NV";

                    loginSuccess = true;
                    // Không cần gán lại targetUrl vì đã để mặc định là Default.aspx ở trên
                }
                else
                {
                    // 2. Kiểm tra bảng khach_hang
                    string sqlKH = $"SELECT MaKH, TenKH FROM khach_hang WHERE TaiKhoan='{u}' AND MatKhau='{p}'";
                    DataTable dtKH = db.Doc(sqlKH);

                    if (dtKH != null && dtKH.Rows.Count > 0)
                    {
                        Session["MaKH"] = dtKH.Rows[0]["MaKH"].ToString();
                        Session["UserName"] = dtKH.Rows[0]["TenKH"].ToString();
                        Session["UserType"] = "KH";

                        loginSuccess = true;
                    }
                }

                if (!loginSuccess)
                {
                    ShowAlert("Tài khoản hoặc mật khẩu không chính xác!");
                }
            }
            catch (Exception ex)
            {
                ShowAlert("Lỗi kết nối database: " + ex.Message);
            }

            // Thực hiện chuyển trang về trang Tổng quan
            if (loginSuccess)
            {
                Response.Redirect(ResolveUrl(targetUrl));
            }
        }
        // --- XỬ LÝ ĐĂNG KÝ KHÁCH HÀNG MỚI ---
        protected void btnRegister_Click(object sender, EventArgs e)
        {
            // Lấy dữ liệu từ giao diện
            string ma = txtRegMaKH.Text;
            string ten = txtRegTen.Text.Trim().Replace("'", "''");

            // LƯU Ý: Phải đảm bảo ID bên .aspx là txtRegCCCD và txtRegDiaChi
            string cccd = txtRegCCCD.Text.Trim();
            string sdt = txtRegSDT.Text.Trim();
            string email = txtRegEmail.Text.Trim().Replace("'", "''");
            string diachi = txtRegDiaChi.Text.Trim().Replace("'", "''");

            string user = txtRegUser.Text.Trim().Replace("'", "''");
            string pass = txtRegPass.Text.Trim();

            // 1. Kiểm tra trống
            if (string.IsNullOrEmpty(user) || string.IsNullOrEmpty(pass) || string.IsNullOrEmpty(ten))
            {
                ShowAlert("Vui lòng nhập đầy đủ thông tin bắt buộc!");
                return;
            }

            // 2. Cập nhật lệnh INSERT đầy đủ các cột (CCCD, DiaChi) khớp với Database
            // Giả định tên cột trong DB của bạn là: MaKH, TenKH, DienThoai, CCCD, Email, DiaChi, TaiKhoan, MatKhau
            string sql = $@"INSERT INTO khach_hang (MaKH, TenKH, DienThoai, CCCD, Email, DiaChi, TaiKhoan, MatKhau) 
                    VALUES ('{ma}', N'{ten}', '{sdt}', '{cccd}', '{email}', N'{diachi}', '{user}', '{pass}')";

            try
            {
                if (db.Ghi(sql) > 0)
                {
                    ShowAlert("Đăng ký thành công! Mời bạn đăng nhập.");
                    mvAuth.ActiveViewIndex = 0; // Quay lại màn hình đăng nhập
                    GenerateCustomerCode(); // Tạo mã mới cho lần sau
                }
                else
                {
                    ShowAlert("Đăng ký thất bại. Vui lòng thử lại.");
                }
            }
            catch (Exception ex)
            {
                ShowAlert("Lỗi đăng ký: " + ex.Message);
            }
        }

        // --- XỬ LÝ QUÊN MẬT KHẨU ---
        protected void btnResetPass_Click(object sender, EventArgs e)
        {
            string email = txtForgotEmail.Text.Trim().Replace("'", "''");
            if (string.IsNullOrEmpty(email)) { ShowAlert("Vui lòng nhập Email đã đăng ký!"); return; }

            // Tìm mật khẩu dựa trên email trong bảng khach_hang
            DataTable dt = db.Doc($"SELECT MatKhau FROM khach_hang WHERE Email='{email}'");

            if (dt != null && dt.Rows.Count > 0)
            {
                ShowAlert("Mật khẩu của bạn là: " + dt.Rows[0]["MatKhau"].ToString());
                mvAuth.ActiveViewIndex = 0;
            }
            else
            {
                ShowAlert("Email này không tồn tại trên hệ thống!");
            }
        }

        private void ShowAlert(string msg)
        {
            // JavaScript Alert an toàn cho cả khi dùng UpdatePanel hoặc không
            string script = $"alert('{msg}');";
            ScriptManager.RegisterStartupScript(this, GetType(), "ServerControlScript", script, true);
        }
    }
}