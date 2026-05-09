using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
// Sửa lại namespace theo đúng Solution trong ảnh
using QUẢN_LÝ_HOTEL.DataAccess;

namespace QUẢN_LÝ_HOTEL.Controllers
{
    public class FinanceController
    {
        CDataAccess db = new CDataAccess();

        // Tự động tính tiền phòng: (Ngày thực tế * Giá của Loại phòng tương ứng)
        public double TinhTienPhongTuDong(string maPhieu)
        {
            // DATEDIFF(day, start, end) cho SQL Server
            string sql = $@"SELECT TOP 1 
                    CASE WHEN DATEDIFF(day, c.GioCheckInThucTe, GETDATE()) = 0 THEN 1 
                    ELSE DATEDIFF(day, c.GioCheckInThucTe, GETDATE()) END * bgp.Gia
                    FROM CHECKIN_CHECKOUT c 
                    JOIN DAT_PHONG dp ON c.MaDatPhong = dp.MaDatPhong
                    JOIN PHONG p ON dp.MaPhong = p.MaPhong 
                    JOIN BANG_GIA_PHONG bgp ON p.MaLoaiPhong = bgp.MaLoaiPhong
                    WHERE c.MaPhieu = '{maPhieu}' 
                    ORDER BY bgp.NgayApDung DESC";

            DataTable dt = db.Doc(sql);
            if (dt != null && dt.Rows.Count > 0)
                return Convert.ToDouble(dt.Rows[0][0]);
            return 0;
        }

        // Tính tổng tiền = Tiền phòng + Tiền dịch vụ
        public double TinhTongThanhToan(string maPhieu)
        {
            double tienPhong = TinhTienPhongTuDong(maPhieu);

            string sqlDV = $"SELECT SUM(SoLuong * DonGia) FROM SU_DUNG_DICH_VU WHERE MaPhieu = '{maPhieu}'";
            DataTable dtDV = db.Doc(sqlDV);
            double tienDV = (dtDV.Rows[0][0] != DBNull.Value) ? Convert.ToDouble(dtDV.Rows[0][0]) : 0;

            return tienPhong + tienDV;
        }

        // Thực hiện Check-out và Cập nhật hóa đơn
        public bool ThucHienCheckOut(string maHD, string maPhieu, string hinhThucTT)
        {
            double tongTien = TinhTongThanhToan(maPhieu);

            // 1. Chèn dữ liệu vào bảng HOA_DON
            string sqlHD = $@"INSERT INTO HOA_DON (MaHD, MaPhieu, TongTien, NgayThanhToan, HinhThucThanhToan, TrangThai) 
                             VALUES ('{maHD}', '{maPhieu}', {tongTien}, NOW(), N'{hinhThucTT}', N'DaThanhToan')";

            if (db.Ghi(sqlHD) > 0)
            {
                // 2. Cập nhật trạng thái phiếu Check-in
                db.Ghi($"UPDATE CHECKIN_CHECKOUT SET TrangThai = N'DaCheckOut', GioCheckOutThucTe = NOW() WHERE MaPhieu = '{maPhieu}'");

                // 3. Đưa trạng thái phòng về 'DonDep' (Lấy mã phòng thông qua MaPhieu)
                string sqlUpdatePhong = $@"UPDATE PHONG SET TrangThai = N'DonDep' 
                                          WHERE MaPhong = (SELECT MaPhong FROM DAT_PHONG dp 
                                          JOIN CHECKIN_CHECKOUT c ON dp.MaDatPhong = c.MaDatPhong 
                                          WHERE c.MaPhieu = '{maPhieu}')";
                return db.Ghi(sqlUpdatePhong) > 0;
            }
            return false;
        }

        // Cập nhật thông tin hóa đơn (Nếu cần sửa đổi)
        public bool CapNhatHoaDon(string maHD, double phuThu, double giamGia, string ghiChu)
        {
            string sql = $"UPDATE HOA_DON SET PhuThu = {phuThu}, GiamGia = {giamGia} WHERE MaHD = '{maHD}'";
            return db.Ghi(sql) > 0;
        }
    }
}