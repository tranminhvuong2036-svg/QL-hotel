using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace WebApplication1.quanlykhachsan
{
    public class CheckInCheckOut
    {
        public string MaPhieu { get; set; }
        public string MaDatPhong { get; set; }
        public string MaNV { get; set; }
        public DateTime GioCheckInThucTe { get; set; }
        public DateTime? GioCheckOutThucTe { get; set; } // Dùng "?" vì lúc Check-in chưa có ngày trả
        public string TrangThai { get; set; } // DangO / DaCheckOut / TreGio
        public string GhiChu { get; set; }
    }
}