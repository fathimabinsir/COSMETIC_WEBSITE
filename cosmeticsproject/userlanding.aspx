<%@ Page Title="" Language="C#" AutoEventWireup="true" CodeBehind="userlanding.aspx.cs" Inherits="cosmeticsproject.userlanding" %>

<!DOCTYPE html>

<html>
<head runat="server">
    <!-- basic -->
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <!-- mobile metas -->
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="viewport" content="initial-scale=1, maximum-scale=1">
    <!-- site metas -->
    <title>Beautiflie</title>
    <meta name="keywords" content="">
    <meta name="description" content="">
    <meta name="author" content="">
    <!-- bootstrap css -->
    <link rel="stylesheet" type="text/css" href="css/bootstrap.min.css">
    <!-- style css -->
    <link rel="stylesheet" type="text/css" href="css/style.css">
    <!-- Responsive-->
    <link rel="stylesheet" href="css/responsive.css">
    <!-- fevicon -->
    <link rel="icon" href="images/fevicon.png" type="image/gif" />
    <!-- Scrollbar Custom CSS -->
    <link rel="stylesheet" href="css/jquery.mCustomScrollbar.min.css">
    <!-- Tweaks for older IEs-->
    <link rel="stylesheet" href="https://netdna.bootstrapcdn.com/font-awesome/4.0.3/css/font-awesome.css">

    <!-- fonts -->
    <link href="https://fonts.googleapis.com/css?family=Great+Vibes|Open+Sans:400,700&display=swap&subset=latin-ext" rel="stylesheet">
    <!-- owl stylesheets -->
    <link rel="stylesheet" href="css/owl.carousel.min.css">
    <link rel="stylesheet" href="css/owl.theme.default.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/fancybox/2.1.5/jquery.fancybox.min.css" media="screen">
    <link href="https://unpkg.com/gijgo@1.9.13/css/gijgo.min.css" rel="stylesheet" type="text/css" />
    <style type="text/css">
        .auto-style1 {
            text-align: center;
            height: 27px;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">
        <!-- header section start -->
        <nav class="navbar navbar-expand-lg navbar-light bg-light">
            <div class="container-fluid d-flex justify-content-between align-items-center w-100">

                <!-- Logo on the left -->
                <a class="navbar-brand" href="index.html">
                    <img src="images/logo.png" alt="Logo" style="height: 50px;">
                </a>

                <!-- Centered Search Box -->
                <div class="mx-auto d-flex" style="width: 40%;">
                    <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control me-2" placeholder="Search"></asp:TextBox>
                    <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-outline-dark" OnClick="btnSearch_Click"  />
                </div>


                <!-- Icons on the right -->
                <div class="d-flex align-items-center">
                    <a class="nav-link" href="userlanding.aspx" title="Home">
                        <i class="fa fa-home fa-lg me-3"></i>
                    </a>
                    <a class="nav-link" href="Feedback.aspx" title="Feedback">
                        <i class="fa fa-comments fa-lg me-3"></i>
                    </a>
                    <a class="nav-link" href="Loginpage.aspx" title="Logout">
                        <i class="fa fa-solid fa-user"></i>
                    </a>
                </div>
            </div>
        </nav>


        <%--<div class="header_section">
         <div class="container-fluid">
            <nav class="navbar navbar-light bg-light justify-content-between">
               <div id="mySidenav" class="sidenav">
                  <a href="javascript:void(0)" class="closebtn" onclick="closeNav()">&times;</a>
                  <a href="index.html">Home</a>
                  <a href="products.html">Products</a>
                  <a href="about.html">login</a>
                  <a href="Feedback.aspx">feedback</a>
                  <a href="contact.html">Contact</a>
               </div>
               <span class="toggle_icon" onclick="openNav()"><img src="images/toggle-icon.png"></span>
               <a class="logo" href="index.html"><img src="images/logo.png"></a></a>
               <form class="form-inline ">
                  <div class="login_text">
                     <ul>
                        <li><a href="#"><img src="images/user-icon.png"></a></li>
                        <li><a href="#"><img src="images/bag-icon.png"></a></li>
                        <li><a href="#"><img src="images/search-icon.png"></a></li>
                     </ul>
                  </div>
               </form>
            </nav>
         </div>
      </div>--%>
        <!-- header section end -->
        <!-- banner section start -->
        <div class="banner_section layout_padding">
            <div id="carouselExampleIndicators" class="carousel slide" data-ride="carousel">
                <div class="carousel-inner">
                    <div class="carousel-item active">
                        <div class="container">
                            <div class="row">
                                <div class="col-sm-6">
                                    <h1 class="banner_taital">Beauty
                                        <br>
                                        World</h1>
                                    <p class="banner_text">Certified premium makeup and skincare products online in India. Shop beauty products from the leading Colorbar Cosmetics store at the best price ...</p>
                                    <%--<div class="read_bt"><a href="#">Buy Now</a></div>--%>
                                </div>
                                <div class="col-sm-6">
                                    <div class="banner_img">
                                        <img src="images/banner-img.png"></div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="carousel-item">
                        <div class="container">
                            <div class="row">
                                <div class="col-sm-6">
                                    <%--<h1 class="banner_taital">Beauty
                                        <br>
                                        World</h1>--%>
                                    <%--<p class="banner_text">Certified premium makeup and skincare products online in India. Shop beauty products from the leading Colorbar Cosmetics store at the best price ...</p>
                                    <%--<div class="read_bt"><a href="#">Buy Now</a></div>--%>
                                </div>
                                <div class="col-sm-6">
                                    <div class="banner_img">
                                      <img src="images/beauty.jpg" /></div>
                                        
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="carousel-item">
                        <div class="container">
                            <div class="row">
                                <div class="col-sm-6">
                                    <%--<h1 class="banner_taital">Beauty
                                        <br>
                                        World</h1>
                                    <p class="banner_text">Certified premium makeup and skincare products online in India. Shop beauty products from the leading Colorbar Cosmetics store at the best price ...</p>
                                    <%--<div class="read_bt"><a href="#">Buy Now</a></div>--%>
                                </div>
                                <div class="col-sm-6">
                                    <div class="banner_img">
                                       <img src="images/cos.jpg"></div>
                                        
                                </div>
                            </div>
                        </div>
                    </div>
                    <%--<div class="carousel-item">
                        <div class="container">
                            <div class="row">
                                <div class="col-sm-6">
                                    <h1 class="banner_taital">Beauty
                                        <br>
                                        World</h1>
                                    <p class="banner_text">Certified premium makeup and skincare products online in India. Shop beauty products from the leading Colorbar Cosmetics store at the best price ...</p>
                                    <%--<div class="read_bt"><a href="#">Buy Now</a></div>--%>
                               <%-- </div>
                                <div class="col-sm-6">
                                    <div class="banner_img">
                                        <img src="images/banner-img.png"></div>
                                </div>--%>
                            <%--</div>
                        </div>--%>
                   <%-- </div>--%>
                </div>
            </div>
        </div>
        <!-- banner section end -->
        <!-- product section start -->
        <div class="product_section layout_padding">
            <div class="container">
                <div class="row">
                    <div class="col-sm-12">
                    </div>
                </div>

                <div id="div1" runat="server">
                    <h1 class="product_taital">Our Categories</h1>
                    <table class="w-100">
                        <tr>
                            <td class="auto-style1">&nbsp;&nbsp; </td>
                        </tr>
                        <tr>
                            <td>
                                <asp:DataList ID="DataList1" runat="server" HorizontalAlign="Center" RepeatDirection="Horizontal">
                                    <ItemTemplate>
                                        <table class="w-100">
                                            <tr>
                                                <td>
                                                    <asp:ImageButton ID="ImageButton1" runat="server" CommandArgument='<%# Eval("Category_id") %>' Height="215px" ImageUrl='<%# Eval("Category_image") %>' OnCommand="ImageButton1_Command1" Width="164px" />
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>&nbsp;</td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label1" runat="server" Text='<%# Eval("Category_name") %>'></asp:Label>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:Label ID="Label2" runat="server" Text='<%# Eval("Category_description") %>'></asp:Label>
                                                </td>
                                            </tr>
                                        </table>
                                    </ItemTemplate>
                                </asp:DataList>
                            </td>
                        </tr>
                        <tr>
                            <td>&nbsp;</td>
                        </tr>
                    </table>
                </div>
               
                <div id="div2" runat="server" style="display:flex;align-items:center;justify-content:center;margin-top:30px;">
                    No items found
                </div>
               
    </form>

    <!-- copyright section end -->
    <!-- Javascript files-->
    <script src="js/jquery.min.js"></script>
    <script src="js/popper.min.js"></script>
    <script src="js/bootstrap.bundle.min.js"></script>
    <script src="js/jquery-3.0.0.min.js"></script>
    <script src="js/plugin.js"></script>
    <!-- sidebar -->
    <script src="js/jquery.mCustomScrollbar.concat.min.js"></script>
    <script src="js/custom.js"></script>
    <!-- javascript -->
    <script src="js/owl.carousel.js"></script>
    <script src="https:cdnjs.cloudflare.com/ajax/libs/fancybox/2.1.5/jquery.fancybox.min.js"></script>
    <script src="https://unpkg.com/gijgo@1.9.13/js/gijgo.min.js" type="text/javascript"></script>
    <script>
        function openNav() {
            document.getElementById("mySidenav").style.width = "100%";
        }

        function closeNav() {
            document.getElementById("mySidenav").style.width = "0";
        }
    </script>
</body>
</html>
