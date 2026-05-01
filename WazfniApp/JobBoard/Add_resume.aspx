<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Add_resume.aspx.cs" Inherits="JobBoard.Add_resume" EnableEventValidation="false" %>

<!DOCTYPE html>

<html lang="en">
  <head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">    
    <meta http-equiv="content-type" content="text/html; charset=utf-8">
    <meta name="author" content="Jobboard">
    
    <title>JobBoard -Add Resume</title>    
    <!-- Favicon -->
    <link rel="shortcut icon" href="assets/img/favicon.png">
    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="assets/css/bootstrap.min.css" type="text/css">    
    <link rel="stylesheet" href="assets/css/jasny-bootstrap.min.css" type="text/css">  
    <link rel="stylesheet" href="assets/css/bootstrap-select.min.css" type="text/css">  
    <!-- Material CSS -->
    <link rel="stylesheet" href="assets/css/material-kit.css" type="text/css">
    <!-- Font Awesome CSS -->
    <link rel="stylesheet" href="assets/fonts/font-awesome.min.css" type="text/css"> 
    <link rel="stylesheet" href="assets/fonts/themify-icons.css"> 

    <!-- Animate CSS -->
    <link rel="stylesheet" href="assets/extras/animate.css" type="text/css">
    <!-- Owl Carousel -->
    <link rel="stylesheet" href="assets/extras/owl.carousel.css" type="text/css">
    <link rel="stylesheet" href="assets/extras/owl.theme.css" type="text/css">
    <!-- Rev Slider CSS -->
    <link rel="stylesheet" href="assets/extras/settings.css" type="text/css"> 
    <!-- Slicknav js -->
    <link rel="stylesheet" href="assets/css/slicknav.css" type="text/css">
    <!-- Main Styles -->
    <link rel="stylesheet" href="assets/css/main.css" type="text/css">
    <!-- Responsive CSS Styles -->
    <link rel="stylesheet" href="assets/css/responsive.css" type="text/css">

    <!-- Color CSS Styles  -->
    <link rel="stylesheet" type="text/css" href="assets/css/colors/red.css" media="screen" />
    
  </head>

  <body>  
      <form id="f" runat ="server">

      <!-- Header Section Start -->
      <div class="header">    
        <div class="logo-menu">
          <nav class="navbar navbar-default main-navigation" role="navigation" data-spy="affix" data-offset-top="50">
            <div class="container">
              <!-- Brand and toggle get grouped for better mobile display -->
              <div class="navbar-header">
                <button type="button" class="navbar-toggle" data-toggle="collapse" data-target="#navbar">
                  <span class="sr-only">Toggle navigation</span>
                  <span class="icon-bar"></span>
                  <span class="icon-bar"></span>
                  <span class="icon-bar"></span>
                </button>
                <a class="navbar-brand logo" href="userhome.aspx"><img src="assets/img/logo.png" alt=""></a>
              </div>

<div class="collapse navbar-collapse" id="navbar">              
                <!-- Start Navigation List -->
                <ul class="nav navbar-nav">
                  <li>
                    <a  href="userhome.aspx">
                    Home <i class="fa "></i>
                    </a>
                  </li>
                  <li>
                    <a href="#" class="active">
                    Candidates <i class="fa fa-angle-down"></i>
                    </a>
                    <ul class="dropdown">
                      <li>
                        <a href="Browse_Job.aspx">
                        Browse Job
                        </a>
                      </li>
                      <li>
                        <a href="Browse_Category.aspx">
                      Browse Categories
                        </a>
                      </li>
                      <li>
                        <a href="browse_resume.aspx">
                        Browse Resume 
                        </a>
                      </li>
                      <li>
                        <a href="Post_Job.aspx">
                        Add Job
                        </a>
                      </li>
                      <li>
                        <a href="Add_resume.aspx">
                       Add Resume
                        </a>
                      </li>
                    </ul>
                  </li>
                  <li>
                    <a href="MyResume.aspx">
                  My Account <i class="fa"></i>
                    </a>
                    
                  </li>
                  <li>
                    <a href="About_us.aspx" >
                    About Us <i class="fa "></i>
                    </a>
                  </li>
                  <li>
                    <a href="Contact_us.aspx">
                    Contact Us <i class="fa "></i>
                    </a>
                  </li>
   
                </ul>
                <ul class="nav navbar-nav navbar-right float-right">
                  <li class="left"><a href="Post_Job.aspx"><i class="ti-pencil-alt"></i> Post A Job</a></li>
                  <li  class="right" ><asp:LinkButton ID="lb1" runat ="server" onclick="l1_click" class="ti-lock" style="height:42px"><p style="margin-left:20px ;margin-top:-21px ;font-weight:700" >SIGN OUT</p></asp:LinkButton> </li>
                </ul>
              </div>   
            </div>
            <!-- Mobile Menu Start -->
            <ul class="wpb-mobile-menu">
              <li>
                <a  href="userhome.aspx">Home</a>
                                       
              </li>
              <li>
                <a href="#" class="active">Candidates</a>
                <ul>
                  <li><a href="Browse_Job.aspx">Browse Job</a></li>
                  <li><a href="Browse_Category.aspx">Browse Categories</a></li>
                  <li><a href="browse_resume.aspx">Browse Resume</a></li>
                  <li><a href="Post_Job.aspx">Add Job</a></li>
                  <li><a href="Add_resume.aspx">Add Resume</a></li>
                </ul>
              </li>
                                             <li>
                <a href="MyResume.aspx" >My Account</a>
                
              </li> 

              <li>
                <a href="About_us.aspx">About Us</a>
                
              </li>
 
              <li>
                <a href="Contact_us.aspx">Contact Us</a>
                
              </li> 
              <li class="btn-m"><a href="Post_Job.aspx"><i class="ti-pencil-alt"></i> Post A Job</a></li>
              <li  class="btn-m" ><asp:LinkButton ID="LinkButton1" runat ="server" onclick="l1_click" class="ti-lock" ><p style="margin-left:20px ;margin-top:-17px ;" >Sign out</p></asp:LinkButton> </li>
            </ul>
            <!-- Mobile Menu End -->  
          </nav>

          <!-- Off Canvas Navigation -->
          <div class="navmenu navmenu-default navmenu-fixed-left offcanvas"> 
          <!--- Off Canvas Side Menu -->
            <div class="close" data-toggle="offcanvas" data-target=".navmenu">
                <i class="ti-close"></i>
            </div>
              <h3 class="title-menu">All Pages</h3>
              <ul class="nav navmenu-nav">
                <li><a href="userhome.aspx">Home</a></li>
                <li><a href="Browse_Job.aspx">Browse Jobs</a></li>
                <li><a href="Browse_Category.aspx">Browse Categories</a></li>
                <li><a href="browse_resume.aspx">Browse Resumes</a></li>
                <li><a href="Post_Job.aspx">Add Job</a></li>
                <li><a href="Add_resume.aspx">Add Resume</a></li>
                <li><a href="About_us.aspx">About us</a></li>            
                <li><a href="Contact_us.aspx">Contact</a></li>
                <li><a href="MyResume.aspx">My Account</a></li>
                <li><a href="ManageResume.aspx">Manage Resumes</a></li> 
                <li><a href="manageJob.aspx">Manage Jobs</a></li>
            </ul><!--- End Menu -->
          </div> <!--- End Off Canvas Side Menu -->
          <div class="tbtn wow pulse" id="menu" data-wow-iteration="infinite" data-wow-duration="500ms" data-toggle="offcanvas" data-target=".navmenu">
            <p><i class="ti-files"></i> All Pages</p>
          </div>
        </div>
      </div>
      <!-- Header Section End -->  

      <!-- Page Header Start -->
      <div class="page-header" style="background: url(assets/img/banner1.jpg);">
        <div class="container">
          <div class="row">         
            <div class="col-md-12">
              <div class="breadcrumb-wrapper">
                <h2 class="product-title"> Add Resume</h2>
                <ol class="breadcrumb">
                  <li><a href="#"><i class="ti-home"></i> My Account</a></li>
                  <li class="current"> Add Resume</li>
                </ol>
              </div>
            </div>
          </div>
        </div>
      </div>
   <!-- Page Header End -->      

      <!-- my resume Section Start -->  

      <section id="content">
<div class="container">
<div class="row">
<div class="col-md-9 col-md-offset-2">
<div class="page-ads box">
<div class="form-ad">
<div class="divider"><h3>Basic information</h3></div>
<div class="form-group is-empty">
<label class="control-label" for="textarea">Name</label>
    <asp:TextBox ID="t1" runat="server" class="form-control" placeholder="Name" type="text" ></asp:TextBox>
<span class="material-input"></span></div>
<div class="form-group is-empty">
<label class="control-label" for="textarea"></label>
<label class="control-label" for="textarea">Email</label>
        <asp:TextBox ID="t2" runat="server" class="form-control" placeholder="Your@domain.com" type="text" ></asp:TextBox>
<span class="material-input"></span></div>
<div class="form-group is-empty">
<label class="control-label" for="textarea">Profession Title</label>
 <asp:TextBox ID="t3" runat="server" class="form-control" placeholder="Headline (e.g. Front-end developer)" type="text" ></asp:TextBox>
<span class="material-input"></span></div>
<div class="form-group is-empty">
<label class="control-label" for="textarea">Location</label>
 <asp:TextBox ID="t4" runat="server" class="form-control" placeholder="Location, e.g" type="text" ></asp:TextBox>
<span class="material-input"></span></div>
<div class="form-group is-empty">
<label class="control-label" for="textarea">Web</label>
 <asp:TextBox ID="t5" runat="server" class="form-control" placeholder="Website address" type="text" ></asp:TextBox>
<span class="material-input"></span></div>
<div class="form-group is-empty">
<label class="control-label" for="textarea">Pre Hour</label>
 <asp:TextBox ID="t6" runat="server" class="form-control" placeholder="Salary, e.g. 85" type="text" ></asp:TextBox>
<span class="material-input"></span></div>
<div class="form-group is-empty">
<label class="control-label" for="textarea">Age</label>
 <asp:TextBox ID="t7" runat="server" class="form-control" placeholder="Years old" type="text" ></asp:TextBox>
<span class="material-input"></span></div>
   <asp:Image ID ="im" runat="server" ImageUrl="~/image/aaa.PNG" /> 
   <asp:FileUpload ID ="f1" runat="server" style="color: #fbf8f8;margin-left: 20px;margin-top: -30px;opacity: 0;"  />
    <br />
<div class="divider"><h3>Education</h3></div>
<div class="form-group is-empty">
<label class="control-label" for="textarea">Degree</label>
 <asp:TextBox ID="t8" runat="server" class="form-control" placeholder="Degree, e.g. Bachelor" type="text" ></asp:TextBox>
<span class="material-input"></span></div>
<div class="form-group is-empty">
<label class="control-label" for="textarea">Field of Study</label>
 <asp:TextBox ID="t9" runat="server" class="form-control" placeholder="Major, e.g Computer Science" type="text" ></asp:TextBox>
<span class="material-input"></span></div>
<div class="form-group is-empty">
<label class="control-label" for="textarea">School</label>
 <asp:TextBox ID="t10" runat="server" class="form-control" placeholder="School name, e.g. Massachusetts Institute of Technology" type="text" ></asp:TextBox>
<span class="material-input"></span></div>
<div class="form-group is-empty">
<div class="row">
<div class="col-md-6">
<label class="control-label" for="textarea">From</label>
 <asp:TextBox ID="t11" runat="server" class="form-control" placeholder="e.g 2014" type="text" ></asp:TextBox>
</div>
<div class="col-md-6">
<label class="control-label" for="textarea">To</label>
 <asp:TextBox ID="t12" runat="server" class="form-control" placeholder="e.g 2018" type="text" ></asp:TextBox>
</div>
</div>
<span class="material-input"></span><span class="material-input"></span></div>
<div class="form-group is-empty">
<label class="control-label" for="textarea">Description</label>
<textarea id ="txt" name="txt" class="form-control" rows="7" placeholder="Description Your Education"></textarea>
<span class="material-input"></span></div>
   <asp:Image ID ="Image1" runat="server" ImageUrl="~/image/bbb.PNG" /> 
   <asp:FileUpload ID ="f2" runat="server" style="color: #fbf8f8;margin-left: 20px;margin-top: -30px;opacity: 0;"  />
<br />
<div class="divider"><h3>Work Experience</h3></div>
<div class="form-group is-empty">
<label class="control-label" for="textarea">Company Name</label>
 <asp:TextBox ID="t13" runat="server" class="form-control" placeholder="Company name" type="text" ></asp:TextBox>
<span class="material-input"></span></div>
<div class="form-group is-empty">
 <label class="control-label" for="textarea">Title</label>
 <asp:TextBox ID="t14" runat="server" class="form-control" placeholder="e.g UI/UX Researcher" type="text" ></asp:TextBox>
<span class="material-input"></span></div>
<div class="form-group is-empty">
<div class="row">
<div class="col-md-6">
<label class="control-label" for="textarea">Date Form</label>
 <asp:TextBox ID="t15" runat="server" class="form-control" placeholder="e.g 2014" type="text" ></asp:TextBox>
</div>
<div class="col-md-6">
<label class="control-label" for="textarea">Date To</label>
 <asp:TextBox ID="t16" runat="server" class="form-control" placeholder="e.g 2018" type="text" ></asp:TextBox>
</div>
</div>
<span class="material-input"></span><span class="material-input"></span></div>
<div class="form-group">
<label class="control-label" for="textarea">Description</label>
<textarea id ="txt1" name="txt" class="form-control" rows="7" placeholder="Description Your Work"></textarea>
<span class="material-input"></span></div>
   <asp:Image ID ="Image2" runat="server" ImageUrl="~/image/bbb.PNG" /> 
   <asp:FileUpload ID ="f3" runat="server" style="color: #fbf8f8;margin-left: 20px;margin-top: -30px;opacity: 0;"  />
<br />

<div class="divider"><h3>Skills</h3></div>
<div class="form-group is-empty">
<div class="row">
<div class="col-md-6">
<label class="control-label" for="textarea">Skill Name</label>
 <asp:TextBox ID="t17" runat="server" class="form-control" placeholder="Skill name, e.g. HTML" type="text" ></asp:TextBox>
</div>
<div class="col-md-6">
<label class="control-label" for="textarea">% (1-100)</label>
 <asp:TextBox ID="t18" runat="server" class="form-control" placeholder="Skill proficiency, e.g. 90" type="text" ></asp:TextBox>
</div>
 <div class="col-md-6">
<label class="control-label" for="textarea">Facebook Account</label>
 <asp:TextBox ID="t19" runat="server" class="form-control" placeholder="Facebook Account" type="text" ></asp:TextBox>
</div>
<div class="col-md-6">
<label class="control-label" for="textarea">Twitter Account</label>
 <asp:TextBox ID="t20" runat="server" class="form-control" placeholder="Twitter Account" type="text" ></asp:TextBox>
</div>
<div class="col-md-6">
<label class="control-label" for="textarea">Google Account</label>
 <asp:TextBox ID="t21" runat="server" class="form-control" placeholder="Google Account" type="text" ></asp:TextBox>
</div>
<div class="col-md-6">
<label class="control-label" for="textarea">Linked in Account</label>
 <asp:TextBox ID="t22" runat="server" class="form-control" placeholder="Linked in Account" type="text" ></asp:TextBox>
</div>
</div>
<span class="material-input"></span><span class="material-input"></span></div>
    <asp:Button ID="b1" runat="server" class="btn btn-common" Text="Save" OnClick="b1_Click"/>
    <asp:Label ID ="l1" runat ="server" Text="" ></asp:Label>
</div>
</div>
</div>
</div>
</div>
</section>



       <!-- my resume Section end -->

      <!-- Footer Section Start -->
      <footer>
        <!-- Footer Area Start -->
        <section class="footer-Content">
          <div class="container">
            <div class="row">
              <div class="col-md-3 col-sm-6 col-xs-12">
                <div class="widget">
                  <h3 class="block-title"><img src="assets/img/logo.png" class="img-responsive" alt="Footer Logo"></h3>
                  <div class="textwidget">
                    <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Quisque lobortis tincidunt est, et euismod purus suscipit quis. Etiam euismod ornare elementum. Sed ex est, consectetur eget facilisis sed, auctor ut purus.</p>
                  </div>
                </div>
              </div>
              <div class="col-md-3 col-sm-6 col-xs-12">
                <div class="widget">
                  <h3 class="block-title">Quick Links</h3>
                  <ul class="menu">
                    <li><a href="About_us.aspx">About Us</a></li>
                    <li><a href="#">Support</a></li>
                    <li><a href="#">License</a></li>
                    <li><a href="#">Terms & Conditions</a></li>
                    <li><a href="Contact_us.aspx">Contact</a></li>
                  </ul>
                </div>
              </div>
              <div class="col-md-3 col-sm-6 col-xs-12">
                <div class="widget">
                  <h3 class="block-title">Trending Jobs</h3>
                  <ul class="menu">
                    <li><a href="#">Android Developer</a></li>
                    <li><a href="#">Senior Teamleader</a></li>
                    <li><a href="#">iOS Developer</a></li>
                    <li><a href="#">Junior Tester</a></li>
                    <li><a href="#">Full Stack Developer</a></li>
                  </ul>
                </div>
              </div>
              <div class="col-md-3 col-sm-6 col-xs-12">
                <div class="widget">
                  <h3 class="block-title">Follow Us</h3>
                  <div class="bottom-social-icons social-icon">  
                    <a class="twitter" href="https://twitter.com"><i class="ti-twitter-alt"></i></a>
                    <a class="facebook" href="https://web.facebook.com"><i class="ti-facebook"></i></a>                   
                    <a class="youtube" href="https://youtube.com"><i class="ti-youtube"></i></a>
                    <a class="dribble" href="https://dribbble.com"><i class="ti-dribbble"></i></a>
                    <a class="linkedin" href="https://www.linkedin.com"><i class="ti-linkedin"></i></a>
                  </div>  
                  <p>Join our mailing list to stay up to date and get notices about our new releases!</p>
                  <form class="subscribe-box">
                    <input type="text" placeholder="Your email">
                    <input type="submit" class="btn-system" value="Send">
                  </form> 
                </div>
              </div>
            </div>
          </div>
        </section>
        <!-- Footer area End -->
        
        <!-- Copyright Start  -->
        <div id="copyright">
          <div class="container">
            <div class="row">
              <div class="col-md-12">
                <p>All Rights reserved &copy; 2019</p>   
              </div>
            </div>
          </div>
        </div>
        <!-- Copyright End -->

      </footer>
      <!-- Footer Section End -->  
      
      <!-- Go To Top Link -->
      <a href="#" class="back-to-top">
        <i class="ti-arrow-up"></i>
      </a>
        
      <div id="loading">
        <div id="loading-center">
          <div id="loading-center-absolute">
            <div class="object" id="object_one"></div>
            <div class="object" id="object_two"></div>
            <div class="object" id="object_three"></div>
            <div class="object" id="object_four"></div>
            <div class="object" id="object_five"></div>
            <div class="object" id="object_six"></div>
            <div class="object" id="object_seven"></div>
            <div class="object" id="object_eight"></div>
          </div>
        </div>
      </div>
        
    <!-- Main JS  -->
    <script type="text/javascript" src="assets/js/jquery-min.js"></script>      
    <script type="text/javascript" src="assets/js/bootstrap.min.js"></script>    
    <script type="text/javascript" src="assets/js/material.min.js"></script>
    <script type="text/javascript" src="assets/js/material-kit.js"></script>
    <script type="text/javascript" src="assets/js/jquery.parallax.js"></script>
    <script type="text/javascript" src="assets/js/owl.carousel.min.js"></script>
    <script type="text/javascript" src="assets/js/jquery.slicknav.js"></script>
    <script type="text/javascript" src="assets/js/main.js"></script>
    <script type="text/javascript" src="assets/js/jquery.counterup.min.js"></script>
    <script type="text/javascript" src="assets/js/waypoints.min.js"></script>
    <script type="text/javascript" src="assets/js/jasny-bootstrap.min.js"></script>
    <script type="text/javascript" src="assets/js/bootstrap-select.min.js"></script>
    <script type="text/javascript" src="assets/js/form-validator.min.js"></script>
    <script type="text/javascript" src="assets/js/contact-form-script.js"></script>    
    <script type="text/javascript" src="assets/js/jquery.themepunch.revolution.min.js"></script>
    <script type="text/javascript" src="assets/js/jquery.themepunch.tools.min.js"></script>
            </form>

  </body>

</html>