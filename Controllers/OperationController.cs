using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
// Sửa lại namespace theo đúng Solution trong ảnh
using QUẢN_LÝ_HOTEL.DataAccess;

namespace QUẢN_LÝ_HOTEL.Controllers
{
    public class OperationController
    {
        CDataAccess db = new CDataAccess();
        SystemControllerr sys = new SystemControllerr();

        // Check-in: Cập nhật phiếu Check-in và đổi trạng thái phòng sang 'DangO'
        public bool ThucHienCheckIn(string maPhieu, string maDatPhong, string maNV)
        {
            // Nên viết thành một Store Procedure hoặc dùng Transaction trong C#
            string sql = $@"
        BEGIN TRANSACTION;
        BEGIN TRY
            INSERT INTO CHECKIN_CHECKOUT (MaPhieu, MaDatPhong, MaNV, GioCheckInThucTe, TrangThai) 
            VALUES ('{maPhieu}', '{maDatPhong}', '{maNV}', GETDATE(), N'DangO');

            UPDATE PHONG SET TrangThai = N'DangO' 
            WHERE MaPhong = (SELECT MaPhong FROM DAT_PHONG WHERE MaDatPhong = '{maDatPhong}');
            
            COMMIT TRANSACTION;
        END TRY
        BEGIN CATCH
            ROLLBACK TRANSACTION;
        END CATCH";
            return db.Ghi(sql) > 0;
        }

        // Lấy danh sách dịch vụ khách đã dùng (Dùng để in hóa đơn hoặc đối soát)
        public DataTable LayDichVuDaSuDung(string maPhieu)
        {
            string sql = $@"SELECT dv.TenDV, sddv.SoLuong, sddv.DonGia, (sddv.SoLuong * sddv.DonGia) as ThanhTien 
                           FROM SU_DUNG_DICH_VU sddv 
                           JOIN DICH_VU dv ON sddv.MaDV = dv.MaDV 
                           WHERE sddv.MaPhieu = '{maPhieu}'";
            return db.Doc(sql);
        }

        // Cập nhật số lượng dịch vụ đã sử dụng
        public bool CapNhatSoLuongDichVu(int maSD, int soLuongMoi)
        {
            string sql = $"UPDATE SU_DUNG_DICH_VU SET SoLuong = {soLuongMoi} WHERE MaSD = {maSD}";
            return db.Ghi(sql) > 0;
        }
    }
}