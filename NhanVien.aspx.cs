using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using QUẢN_LÝ_HOTEL.Controllers; // Đồng bộ Namespace dự án

namespace QUẢN_LÝ_HOTEL
{
    public partial class NhanVien : Page
    {
        SystemControllerr sys = new SystemControllerr();

        protected void Page_Load(object sender, EventArgs e)
        {
            // Kiểm tra quyền: Chỉ nhân viên (NV) mới được vào trang này
            if (Session["UserType"] == null || Session["UserType"].ToString() != "NV")
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadGrid();
            }
        }

        private void LoadGrid()
        {
            // Sử dụng hàm đã sửa tên trong Controller của bạn
            gvNhanVien.DataSource = sys.LayTatCaNhanVien();
            gvNhanVien.DataBind();
        }

        // --- XỬ LÝ LƯU (THÊM HOẶC CẬP NHẬT) ---
        protected void btnLuu_Click(object sender, EventArgs e)
        {
            string ma = txtMaNV.Text.Trim().Replace("'", "''");
            string ten = txtTenNV.Text.Trim().Replace("'", "''");
            string sdt = txtSDT.Text.Trim();

            if (string.IsNullOrEmpty(ma) || string.IsNullOrEmpty(ten))
            {
                ShowAlert("Vui lòng nhập đầy đủ Mã và Tên nhân viên!");
                return;
            }

            // Kiểm tra xem mã này đã tồn tại chưa để quyết định INSERT hay UPDATE
            DataTable dtCheck = sys.conn.Doc($"SELECT MaNV FROM NHAN_VIEN WHERE MaNV='{ma}'");
            string sql = "";

            if (dtCheck != null && dtCheck.Rows.Count > 0)
            {
                // Nếu tồn tại rồi thì CẬP NHẬT (Update)
                sql = $@"UPDATE NHAN_VIEN SET TenNV = N'{ten}', DienThoai = '{sdt}' WHERE MaNV = '{ma}'";
            }
            else
            {
                // Nếu chưa có thì THÊM MỚI (Insert)
                sql = $@"INSERT INTO NHAN_VIEN (MaNV, TenNV, DienThoai) VALUES ('{ma}', N'{ten}', '{sdt}')";
            }

            if (sys.conn.Ghi(sql) > 0)
            {
                ShowAlert("Lưu dữ liệu nhân viên thành công!");
                ResetForm();
                LoadGrid();
            }
        }

        // --- XỬ LÝ SỰ KIỆN TRÊN GRIDVIEW (SỬA/XÓA) ---
        protected void gvNhanVien_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            string maNV = e.CommandArgument.ToString();

            if (e.CommandName == "XoaNV")
            {
                string sql = $"DELETE FROM NHAN_VIEN WHERE MaNV = '{maNV}'";
                if (sys.conn.Ghi(sql) > 0)
                {
                    LoadGrid();
                }
            }
            else if (e.CommandName == "SuaNV")
            {
                // Đổ dữ liệu từ dòng đã chọn lên các ô nhập liệu
                DataTable dt = sys.conn.Doc($"SELECT * FROM NHAN_VIEN WHERE MaNV = '{maNV}'");
                if (dt != null && dt.Rows.Count > 0)
                {
                    txtMaNV.Text = dt.Rows[0]["MaNV"].ToString();
                    txtTenNV.Text = dt.Rows[0]["TenNV"].ToString();
                    txtSDT.Text = dt.Rows[0]["DienThoai"].ToString();

                    // Khóa ô Mã nhân viên không cho sửa khi đang ở chế độ Edit
                    txtMaNV.ReadOnly = true;
                    txtMaNV.CssClass = "form-control bg-light";
                }
            }
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            ResetForm();
        }

        private void ResetForm()
        {
            txtMaNV.Text = "";
            txtTenNV.Text = "";
            txtSDT.Text = "";
            txtMaNV.ReadOnly = false;
            txtMaNV.CssClass = "form-control";
        }

        private void ShowAlert(string msg)
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "alert", $"alert('{msg}');", true);
        }
    }
}