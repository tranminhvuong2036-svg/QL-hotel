using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using QUẢN_LÝ_HOTEL.Controllers; // Đã đồng bộ theo namespace mới của bạn

namespace QUẢN_LÝ_HOTEL.menu
{
    public partial class LoaiPhong : System.Web.UI.Page
    {
        // Khởi tạo controller để kết nối database
        SystemControllerr sys = new SystemControllerr();

        protected void Page_Load(object sender, EventArgs e)
        {
            // 1. Kiểm tra bảo mật đăng nhập
            if (Session["User"] == null)
            {
                Response.Redirect("../Login.aspx");
                return;
            }

            // 2. Load dữ liệu lần đầu
            if (!IsPostBack)
            {
                LoadData();
            }
        }

        // Hàm nạp danh sách loại phòng lên GridView
        private void LoadData()
        {
            try
            {
                string sql = "SELECT MaLoaiPhong, TenLoaiPhong, SoNguoiToiDa, MoTa FROM LOAI_PHONG ORDER BY MaLoaiPhong ASC";
                gvLoaiPhong.DataSource = sys.conn.Doc(sql);
                gvLoaiPhong.DataKeyNames = new string[] { "MaLoaiPhong" }; // Thiết lập khóa chính cho GridView
                gvLoaiPhong.DataBind();
            }
            catch (Exception ex)
            {
                ThongBao("Lỗi tải dữ liệu: " + ex.Message);
            }
        }

        // Xử lý sự kiện Lưu (Thêm mới hoặc Cập nhật)
        protected void btnSave_Click(object sender, EventArgs e)
        {
            string ma = txtMaLoai.Text.Trim().Replace("'", "''");
            string ten = txtTenLoai.Text.Trim().Replace("'", "''");
            string moTa = txtMoTa.Text.Trim().Replace("'", "''");
            int soNguoi = int.TryParse(txtSoNguoi.Text, out int n) ? n : 1;

            if (string.IsNullOrEmpty(ma) || string.IsNullOrEmpty(ten))
            {
                ThongBao("Vui lòng nhập đầy đủ Mã và Tên loại phòng!");
                return;
            }

            string sql = "";
            if (string.IsNullOrEmpty(hfMaLoai.Value)) // Chế độ: THÊM MỚI
            {
                // Kiểm tra trùng mã
                DataTable check = sys.conn.Doc($"SELECT MaLoaiPhong FROM LOAI_PHONG WHERE MaLoaiPhong='{ma}'");
                if (check.Rows.Count > 0)
                {
                    ThongBao("Mã loại phòng này đã tồn tại trong hệ thống!");
                    return;
                }
                sql = $"INSERT INTO LOAI_PHONG (MaLoaiPhong, TenLoaiPhong, SoNguoiToiDa, MoTa) VALUES ('{ma}', N'{ten}', {soNguoi}, N'{moTa}')";
            }
            else // Chế độ: CẬP NHẬT
            {
                sql = $"UPDATE LOAI_PHONG SET TenLoaiPhong=N'{ten}', SoNguoiToiDa={soNguoi}, MoTa=N'{moTa}' WHERE MaLoaiPhong='{ma}'";
            }

            if (sys.conn.Ghi(sql) > 0)
            {
                ThongBao("Cập nhật dữ liệu thành công!");
                btnReset_Click(null, null); // Xóa trắng form
                LoadData(); // Load lại bảng
            }
            else
            {
                ThongBao("Có lỗi xảy ra trong quá trình lưu dữ liệu.");
            }
        }

        // Xử lý các lệnh trên GridView (Sửa/Xóa)
        protected void gvLoaiPhong_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "EditRow")
            {
                // Lấy chỉ số dòng được chọn
                int index = Convert.ToInt32(e.CommandArgument);
                string maLoai = gvLoaiPhong.DataKeys[index].Value.ToString();

                DataTable dt = sys.conn.Doc($"SELECT * FROM LOAI_PHONG WHERE MaLoaiPhong='{maLoai}'");
                if (dt.Rows.Count > 0)
                {
                    DataRow r = dt.Rows[0];
                    hfMaLoai.Value = r["MaLoaiPhong"].ToString();
                    txtMaLoai.Text = r["MaLoaiPhong"].ToString();
                    txtMaLoai.ReadOnly = true; // Không cho sửa khóa chính khi cập nhật

                    txtTenLoai.Text = r["TenLoaiPhong"].ToString();
                    txtSoNguoi.Text = r["SoNguoiToiDa"].ToString();
                    txtMoTa.Text = r["MoTa"].ToString();

                    btnSave.Text = "Cập nhật thay đổi";
                    btnSave.CssClass = "btn btn-warning fw-bold w-100";
                }
            }
            else if (e.CommandName == "DeleteRow")
            {
                string ma = e.CommandArgument.ToString();

                // KIỂM TRA RÀNG BUỘC: Nếu đã có phòng thuộc loại này thì không được xóa
                // (Phòng ngừa lỗi khóa ngoại DB)
                DataTable checkUsage = sys.conn.Doc($"SELECT TOP 1 MaPhong FROM PHONG WHERE MaLoaiPhong='{ma}'");
                if (checkUsage.Rows.Count > 0)
                {
                    ThongBao("Lỗi: Không thể xóa vì hiện đang có các phòng thuộc loại này!");
                    return;
                }

                if (sys.conn.Ghi($"DELETE FROM LOAI_PHONG WHERE MaLoaiPhong='{ma}'") > 0)
                {
                    ThongBao("Đã xóa loại phòng thành công.");
                    LoadData();
                }
            }
        }

        // Nút Hủy/Làm mới form
        protected void btnReset_Click(object sender, EventArgs e)
        {
            hfMaLoai.Value = "";
            txtMaLoai.Text = "";
            txtMaLoai.ReadOnly = false;
            txtTenLoai.Text = "";
            txtSoNguoi.Text = "1";
            txtMoTa.Text = "";
            btnSave.Text = "Lưu loại phòng";
            btnSave.CssClass = "btn btn-primary fw-bold w-100";
        }

        // Hàm tiện ích để hiển thị thông báo alert JavaScript
        private void ThongBao(string msg)
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "alert", $"alert('{msg.Replace("'", "\"")}');", true);
        }
    }
}