using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Web;

namespace MVCproject.Models
{
    public class InsertCls
    {
        [Required(ErrorMessage ="****")]
        public string name { set; get; }
        [Range(18,50,ErrorMessage ="enter the valid age")]
        public int age { set; get; }
        [Required(ErrorMessage = "****")]
        public string addr { set; get; }
        public string msg { set; get; } 
    }
}