using System;
using System.Data;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;
using QUẢN_LÝ_HOTEL.Controllers; // Đồng bộ namespace

namespace QUẢN_LÝ_HOTEL.menu
{
    public partial class DichVu : System.Web.UI.Page
    {
        SystemControllerr sys = new SystemControllerr();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["User"] == null)
            {
                Response.Redirect("../Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadData();
                LoadDanhMucDichVu();
            }
        }

        private void LoadData()
        {
            // 1. Lấy danh sách phiếu đặt đang lưu trú (Chưa Check-out thực tế)
            string sqlPhieu = "SELECT MaPhieu, MaDatPhong FROM CHECK_IN_OUT WHERE GioCheckOutThucTe IS NULL";
            DataTable dtPhieu = sys.conn.Doc(sqlPhieu);

            ddlPhieuDat.DataSource = dtPhieu;
            ddlPhieuDat.DataTextField = "MaDatPhong";
            ddlPhieuDat.DataValueField = "MaPhieu";
            ddlPhieuDat.DataBind();
            ddlPhieuDat.Items.Insert(0, new ListItem("-- Chọn phòng đang ở --", ""));

            // 2. Lấy danh sách dịch vụ vào DropDown để chọn nhanh
            ddlDichVu.DataSource = sys.conn.Doc("SELECT MaDV, TenDV FROM DICH_VU");
            ddlDichVu.DataTextField = "TenDV";
            ddlDichVu.DataValueField = "MaDV";
            ddlDichVu.DataBind();
            ddlDichVu.Items.Insert(0, new ListItem("-- Chọn dịch vụ --", ""));

            // 3. Hiển thị bảng theo dõi sử dụng dịch vụ hiện tại (Join 5 bảng để lấy tên phòng và đơn giá)
            string sqlList = @"SELECT p.TenPhong, d.TenDV, s.SoLuong, d.DonGia, d.DVT, (s.SoLuong * d.DonGia) as ThanhTien
                               FROM SUDUNG_DICHVU s
                               JOIN DICH_VU d ON s.MaDV = d.MaDV
                               JOIN CHECK_IN_OUT c ON s.MaPhieu = c.MaPhieu
                               JOIN DAT_PHONG dp ON c.MaDatPhong = dp.MaDatPhong
                               JOIN PHONG p ON dp.MaPhong = p.MaPhong
                               WHERE c.GioCheckOutThucTe IS NULL";
            gvSuDungDV.DataSource = sys.conn.Doc(sqlList);
            gvSuDungDV.DataBind();
        }

        private void LoadDanhMucDichVu()
        {
            // Hiển thị danh sách dịch vụ trong kho
            gvDanhMucDichVu.DataSource = sys.conn.Doc("SELECT * FROM DICH_VU");
            gvDanhMucDichVu.DataKeyNames = new string[] { "MaDV" };
            gvDanhMucDichVu.DataBind();
        }

        protected void btnSaveDichVu_Click(object sender, EventArgs e)
        {
            string ten = txtTenDV.Text.Trim();
            string gia = txtDonGia.Text.Trim();
            string dvt = txtDVT.Text.Trim();
            string fileName = "";

            if (fuHinhAnh.HasFile)
            {
                // Lưu ảnh vào thư mục Content/img/dichvu/
                fileName = Guid.NewGuid().ToString() + Path.GetExtension(fuHinhAnh.FileName);
                string folderPath = Server.MapPath("~/Content/img/dichvu/");
                if (!Directory.Exists(folderPath)) Directory.CreateDirectory(folderPath);
                fuHinhAnh.SaveAs(folderPath + fileName);
            }

            string sql = "";
            if (string.IsNullOrEmpty(hfMaDV.Value)) // Thêm mới
            {
                if (string.IsNullOrEmpty(fileName)) fileName = "default.png";
                sql = $"INSERT INTO DICH_VU (TenDV, DonGia, DVT, HinhAnh) VALUES ('{ten}', {gia}, '{dvt}', '{fileName}')";
            }
            else // Cập nhật
            {
                string updateAnh = fuHinhAnh.HasFile ? $", HinhAnh='{fileName}'" : "";
                sql = $"UPDATE DICH_VU SET TenDV='{ten}', DonGia={gia}, DVT='{dvt}' {updateAnh} WHERE MaDV='{hfMaDV.Value}'";
            }

            if (sys.conn.Ghi(sql) > 0)
            {
                ThongBao("Cập nhật danh mục thành công!");
                ClearForm();
                LoadDanhMucDichVu();
                LoadData();
            }
        }

        protected void gvDanhMucDichVu_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "SuaDV")
            {
                int index = Convert.ToInt32(e.CommandArgument);
                hfMaDV.Value = gvDanhMucDichVu.DataKeys[index].Value.ToString();

                // Lưu ý: index ô Cells phụ thuộc vào thiết kế .aspx của bạn
                txtTenDV.Text = gvDanhMucDichVu.Rows[index].Cells[1].Text;
                txtDonGia.Text = gvDanhMucDichVu.Rows[index].Cells[2].Text.Replace(",", "").Replace(".00", "");
                txtDVT.Text = gvDanhMucDichVu.Rows[index].Cells[3].Text;
            }
            else if (e.CommandName == "XoaDV")
            {
                string ma = e.CommandArgument.ToString();
                try
                {
                    if (sys.conn.Ghi($"DELETE FROM DICH_VU WHERE MaDV='{ma}'") > 0)
                    {
                        LoadDanhMucDichVu();
                    }
                }
                catch
                {
                    ThongBao("Không thể xóa dịch vụ này vì đang có lịch sử sử dụng!");
                }
            }
        }

        protected void btnAddDV_Click(object sender, EventArgs e)
        {
            string maPhieu = ddlPhieuDat.SelectedValue;
            string maDV = ddlDichVu.SelectedValue;

            if (string.IsNullOrEmpty(maPhieu) || string.IsNullOrEmpty(maDV))
            {
                ThongBao("Vui lòng chọn Phòng (Mã Đặt) và Dịch vụ!");
                return;
            }

            int sl = 1;
            int.TryParse(txtSoLuong.Text, out sl);

            // MySQL dùng NOW() để lấy thời gian hiện tại
            string sql = $"INSERT INTO SUDUNG_DICHVU (MaPhieu, MaDV, SoLuong, ThoiGian) VALUES ('{maPhieu}', '{maDV}', {sl}, NOW())";

            if (sys.conn.Ghi(sql) > 0)
            {
                ThongBao("Đã thêm dịch vụ cho khách thành công!");
                LoadData();
            }
        }

        private void ClearForm()
        {
            hfMaDV.Value = "";
            txtTenDV.Text = "";
            txtDonGia.Text = "";
            txtDVT.Text = "";
        }

        private void ThongBao(string msg)
        {
            string safeMsg = msg.Replace("'", "\"");
            ScriptManager.RegisterStartupScript(this, GetType(), "alert", $"alert('{safeMsg}');", true);
        }
    }
}