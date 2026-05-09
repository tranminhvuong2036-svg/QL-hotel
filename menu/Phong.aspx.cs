using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using QUẢN_LÝ_HOTEL.Controllers;

namespace QUẢN_LÝ_HOTEL.menu
{
    public partial class Phong : System.Web.UI.Page
    {
        // Khởi tạo controller để thực thi các câu lệnh SQL
        SystemControllerr sys = new SystemControllerr();

        protected void Page_Load(object sender, EventArgs e)
        {
            // 1. Bảo mật: Kiểm tra Session đăng nhập
            if (Session["UserName"] == null)
            {
                Response.Redirect("../Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadLoaiPhong();
                LoadData();
                hfIsEdit.Value = "false";
            }
        }

        // 1. Tải danh mục loại phòng (MySQL syntax)
        private void LoadLoaiPhong()
        {
            try
            {
                DataTable dt = sys.conn.Doc("SELECT MaLoaiPhong, TenLoaiPhong FROM loai_phong");
                if (dt != null && dt.Rows.Count > 0)
                {
                    ddlLoaiPhong.DataSource = dt;
                    ddlLoaiPhong.DataTextField = "TenLoaiPhong";
                    ddlLoaiPhong.DataValueField = "MaLoaiPhong";
                    ddlLoaiPhong.DataBind();
                }
                ddlLoaiPhong.Items.Insert(0, new ListItem("-- Chọn loại phòng --", ""));
            }
            catch (Exception ex)
            {
                ThongBao("Lỗi load loại phòng: " + ex.Message);
            }
        }

        // 2. Tự động lấy giá hiện tại khi chọn loại phòng
        protected void ddlLoaiPhong_SelectedIndexChanged(object sender, EventArgs e)
        {
            string maLoai = ddlLoaiPhong.SelectedValue;
            if (!string.IsNullOrEmpty(maLoai))
            {
                string sql = $"SELECT Gia FROM bang_gia_phong WHERE MaLoaiPhong='{maLoai}' ORDER BY NgayApDung DESC LIMIT 1";
                DataTable dt = sys.conn.Doc(sql);
                txtGiaPhong.Text = (dt != null && dt.Rows.Count > 0) ? dt.Rows[0]["Gia"].ToString() : "0";
            }
            else
            {
                txtGiaPhong.Text = "0";
            }
        }

        // 3. Hiển thị danh sách phòng
        private void LoadData()
        {
            string sql = @"
                SELECT 
                    p.MaPhong, 
                    p.TenPhong, 
                    p.Tang, 
                    p.TrangThai, 
                    p.HinhAnh,
                    IFNULL(lp.TenLoaiPhong, 'Chưa phân loại') as TenLoaiPhong,
                    (SELECT Gia 
                     FROM bang_gia_phong bg 
                     WHERE bg.MaLoaiPhong = p.MaLoaiPhong 
                     ORDER BY NgayApDung DESC LIMIT 1) as GiaPhong
                FROM phong p
                LEFT JOIN loai_phong lp ON p.MaLoaiPhong = lp.MaLoaiPhong
                ORDER BY p.MaPhong ASC";

            DataTable dt = sys.conn.Doc(sql);
            gvPhong.DataSource = dt;
            gvPhong.DataBind();
        }

        // 4. Hàm xử lý Sửa/Xóa trực tiếp trên GridView (GIẢI QUYẾT LỖI COMPILATION ERROR)
        protected void gvPhong_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            try
            {
                if (e.CommandName == "EditRow")
                {
                    int index = Convert.ToInt32(e.CommandArgument);
                    string maPhong = gvPhong.DataKeys[index].Value.ToString();

                    DataTable dt = sys.conn.Doc($"SELECT * FROM phong WHERE MaPhong = '{maPhong}'");
                    if (dt != null && dt.Rows.Count > 0)
                    {
                        DataRow r = dt.Rows[0];
                        txtMaPhong.Text = r["MaPhong"].ToString();
                        txtMaPhong.ReadOnly = true; // Không cho sửa mã khi đang cập nhật
                        txtTenPhong.Text = r["TenPhong"].ToString();
                        txtTang.Text = r["Tang"].ToString();
                        txtMoTa.Text = r["MoTaPhong"].ToString();

                        if (ddlLoaiPhong.Items.FindByValue(r["MaLoaiPhong"].ToString()) != null)
                            ddlLoaiPhong.SelectedValue = r["MaLoaiPhong"].ToString();

                        if (ddlTrangThai.Items.FindByValue(r["TrangThai"].ToString()) != null)
                            ddlTrangThai.SelectedValue = r["TrangThai"].ToString();

                        ddlLoaiPhong_SelectedIndexChanged(null, null);

                        hfIsEdit.Value = "true";
                        btnSave.Text = "Cập nhật";
                        btnSave.CssClass = "btn btn-warning fw-bold w-100";
                    }
                }
                else if (e.CommandName == "DeleteRow")
                {
                    string ma = e.CommandArgument.ToString();
                    if (sys.conn.Ghi($"DELETE FROM phong WHERE MaPhong='{ma}'") > 0)
                    {
                        ThongBao("Xóa phòng thành công!");
                        LoadData();
                    }
                }
            }
            catch (Exception ex)
            {
                ThongBao("Lỗi thao tác: " + ex.Message);
            }
        }

        // 5. Chức năng Lưu (Gộp logic Thêm và Cập nhật - Đã làm sạch dữ liệu)
        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                string ma = txtMaPhong.Text.Trim().Replace("'", "''");
                string ten = txtTenPhong.Text.Trim().Replace("'", "''");
                string loai = ddlLoaiPhong.SelectedValue;
                string status = ddlTrangThai.SelectedValue;
                string mota = txtMoTa.Text.Trim().Replace("'", "''");
                int tang = 0;
                int.TryParse(txtTang.Text, out tang);

                if (string.IsNullOrEmpty(ma) || string.IsNullOrEmpty(loai))
                {
                    ThongBao("Vui lòng nhập Mã phòng và chọn Loại phòng!");
                    return;
                }

                // Xử lý File ảnh
                string fileName = "";
                if (fuHinhAnh.HasFile)
                {
                    string extension = Path.GetExtension(fuHinhAnh.FileName).ToLower();
                    string[] allowed = { ".jpg", ".png", ".jpeg", ".webp" };
                    if (Array.Exists(allowed, x => x == extension))
                    {
                        fileName = "Room_" + ma + "_" + DateTime.Now.Ticks + extension;
                        string folderPath = Server.MapPath("~/Content/img/phong/");
                        if (!Directory.Exists(folderPath)) Directory.CreateDirectory(folderPath);
                        fuHinhAnh.SaveAs(Path.Combine(folderPath, fileName));
                    }
                }

                string sql = "";
                if (hfIsEdit.Value == "false")
                {
                    // Chế độ Thêm mới: Kiểm tra trùng mã
                    DataTable checkTrung = sys.conn.Doc($"SELECT MaPhong FROM phong WHERE MaPhong='{ma}' LIMIT 1");
                    if (checkTrung != null && checkTrung.Rows.Count > 0)
                    {
                        ThongBao("Lỗi: Mã phòng này đã tồn tại trong hệ thống!");
                        return;
                    }

                    string imgName = string.IsNullOrEmpty(fileName) ? "no-room.png" : fileName;
                    sql = $"INSERT INTO phong (MaPhong, MaLoaiPhong, TenPhong, Tang, TrangThai, MoTaPhong, HinhAnh) " +
                          $"VALUES ('{ma}', '{loai}', '{ten}', {tang}, '{status}', '{mota}', '{imgName}')";
                }
                else
                {
                    // Chế độ Cập nhật
                    string updateAnh = !string.IsNullOrEmpty(fileName) ? $", HinhAnh='{fileName}'" : "";
                    sql = $@"UPDATE phong SET 
                             MaLoaiPhong='{loai}', 
                             TenPhong='{ten}', 
                             Tang={tang}, 
                             TrangThai='{status}', 
                             MoTaPhong='{mota}' 
                             {updateAnh} 
                             WHERE MaPhong='{ma}'";
                }

                if (sys.conn.Ghi(sql) > 0)
                {
                    string msg = (hfIsEdit.Value == "false") ? "Thêm phòng thành công!" : "Cập nhật thành công!";
                    LoadData();
                    btnReset_Click(null, null);
                    ThongBao(msg);
                }
                else
                {
                    ThongBao("Thao tác thất bại, vui lòng kiểm tra lại!");
                }
            }
            catch (Exception ex)
            {
                ThongBao("Lỗi hệ thống: " + ex.Message);
            }
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtMaPhong.Text = "";
            txtMaPhong.ReadOnly = false;
            txtTenPhong.Text = "";
            txtTang.Text = "";
            txtGiaPhong.Text = "0";
            txtMoTa.Text = "";
            if (ddlLoaiPhong.Items.Count > 0) ddlLoaiPhong.SelectedIndex = 0;
            ddlTrangThai.SelectedIndex = 0;
            hfIsEdit.Value = "false";
            btnSave.Text = "Lưu phòng";
            btnSave.CssClass = "btn btn-primary fw-bold w-100";
        }

        private void ThongBao(string msg)
        {
            string cleanMsg = msg.Replace("'", "\"").Replace("\r", "").Replace("\n", "");
            ScriptManager.RegisterStartupScript(this, GetType(), "alert", $"alert('{cleanMsg}');", true);
        }

        public string GetStatusClass(object status)
        {
            string s = status?.ToString();
            switch (s)
            {
                case "Trong": return "badge bg-success";
                case "DangO": return "badge bg-danger";
                case "SuaChua": return "badge bg-warning text-dark";
                default: return "badge bg-secondary";
            }
        }

        public string GetStatusText(object status)
        {
            string s = status?.ToString();
            switch (s)
            {
                case "Trong": return "Còn trống";
                case "DangO": return "Đang ở";
                case "SuaChua": return "Bảo trì";
                case "DonDep": return "Dọn dẹp";
                default: return s;
            }
        }
    }
}