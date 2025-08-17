using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using MVCproject.Models;

namespace MVCproject.Controllers
{
    public class DBinsertController : Controller
    {
        // GET: DBinsert
        mvcarchitetureEntities dbobj = new mvcarchitetureEntities();
        public ActionResult insertpageload(InsertCls obcls)
        {
            return View();
        }
        public ActionResult insertclick(InsertCls obcls)
        {
            if (ModelState.IsValid)
            {
                dbobj.testtabinsert(obcls.name, obcls.age, obcls.addr);
                obcls.msg = "inserted";
                return View("insertpageload",obcls);
            }
            else
            {
                return View("insertpageload", obcls);
            }
        }
    }
}