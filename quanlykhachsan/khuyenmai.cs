using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace WebApplication1.quanlykhachsan
{
    public class KhuyenMai
    {
        public string MaKM { get; set; }
        public string TenKM { get; set; }
        public string LoaiGiam { get; set; } // PhanTram / TienMat
        public double GiaTriGiam { get; set; }
        public DateTime NgayBatDau { get; set; }
        public DateTime NgayKetThuc { get; set; }
        public string TrangThai { get; set; }
    }
}