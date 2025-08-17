using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace cosmeticsproject
{
    public class cartitem
    {
        public int cartid { set; get; }
        public int proid { set; get; }
        public int userid { set; get; }
        public  int quantity { set; get; }
        public int subtotal { set; get; }
    }
}