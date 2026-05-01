<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="userhome.aspx.cs" Inherits="JobBoard.userhome"  EnableEventValidation="false"%>
<!DOCTYPE html>

<html lang="en">
  <head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">    
    <meta http-equiv="content-type" content="text/html; charset=utf-8">
    <meta name="author" content="Jobboard">
    
    <title>JobBoard-Home</title>    
      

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
      <form id="f1" runat="server">
      <!-- Header Section Start -->
      <div class="header">    
        <!-- Start intro section -->
        <section id="intro" class="section-intro">
          <div class="logo-menu">
            <nav class="navbar navbar-default" role="navigation" data-spy="affix" data-offset-top="50">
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
                    <a  href="userhome.aspx" class="active">
                    Home <i class="fa "></i>
                    </a>
                  </li>
                  <li>
                    <a href="#">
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
                <a  href="userhome.aspx" class="active">Home</a>
                                       
              </li>
              <li>
                <a href="#">Candidates</a>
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
     
      <!-- Header Section End -->    

      <div class="search-container">
        <div class="container">
          <div class="row">
            <div class="col-md-12">
              <h1>Find the job that fits your life</h1><br><h2>More than <strong>12,000</strong> jobs are waiting to Kickstart your career!</h2>
              <div class="content">
                  <div class="row">
                    <div class="col-md-4 col-sm-6">
                      <div class="form-group">
                          <asp:TextBox ID="t1" runat="server" class="form-control" type="text" placeholder="job title / keywords / company name"></asp:TextBox>
                        <i class="ti-time"></i>
                      </div>
                    </div>
                    <div class="col-md-4 col-sm-6">
                      <div class="form-group">
                          <asp:TextBox ID="t2" runat="server" class="form-control" type="text" placeholder="city / province / zip code"></asp:TextBox>
                        <i class="ti-location-pin"></i>
                      </div>
                    </div>
                    <div class="col-md-3 col-sm-6">
                      <div class="search-category-container">
                        <label class="styled-select">
                <asp:DropDownList ID ="drop1" runat="server" class= "dropdown-product selectpicker  btn-group bootstrap-select dropdown-product" style="max-height: 242.5px; overflow: hidden; min-height: 139px;">
    </asp:DropDownList>

                        </label>
                      </div>
                    </div>
                    <div class="col-md-1 col-sm-6">
                        <asp:LinkButton ID ="l1" runat ="server" type="button" class="btn btn-search-icon" OnClick="l1_Click1"><i class="ti-search"></i></asp:LinkButton>
                    </div>
                  </div>
              </div>
              <div class="popular-jobs">
                <b>Popular Keywords: </b>
                  <asp:LinkButton ID="link1" runat="server" Text="Web Design" OnClick="link1_Click"></asp:LinkButton>
                  <asp:LinkButton ID="link2" runat="server" Text="Manager" OnClick="link2_Click"></asp:LinkButton>
                  <asp:LinkButton ID="link3" runat="server" Text="Programming" OnClick="link3_Click"></asp:LinkButton>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>
    <!-- end intro section -->
    </div>
      
    
    <!-- Find Job Section Start -->
    <section class="find-job section">
      <div class="container">
        <div class="row">
          <div class="col-md-12">
                  <asp:Repeater ID="d1" runat="server">
            <HeaderTemplate>
            <ul>
        </HeaderTemplate>
            <ItemTemplate>
            <div class="job-list" style="width:100% ;padding:10px">
              <div class="thumb" style="margin-right: 10px;">

                <a href="Job_Details.aspx?pid=<%#Eval("jobid") %>"><img src="image/<%#Eval("imagepath") %>" alt="" class="img"></a>
              </div>
              <div class="job-list-content">
                <h4><a href="Job_Details.aspx?pid=<%#Eval("jobid") %>"><%#Eval("jobtitle") %></a></h4>
                <p><%#Eval("description") %></p>
              </div>
</div>
              
            
                
        
                   </ItemTemplate>
         <FooterTemplate>
            </ul>
        </FooterTemplate>

      </asp:Repeater>

            
            
            
          </div>
          
        </div>
      </div>
    </section>
    <!-- Find Job Section End -->

    <!-- Category Section Start -->
    
    <!-- Category Section End -->  

    <!-- Featured Jobs Section Start -->
    <section class="featured-jobs section">
      <div class="container">
        <h2 class="section-title">
          Featured Jobs
        </h2>
        <div class="row">
         <asp:Repeater ID="Repeater1" runat="server">
            <HeaderTemplate>
            <ul>
        </HeaderTemplate>
            <ItemTemplate>

          <div class="col-md-4 col-sm-6 col-xs-12">
            <div class="featured-item">
              <div class="featured-wrap">
                <div class="featured-inner">
                  <figure class="item-thumb">
                    <a class="hover-effect" href="Job_Details.aspx?pid=<%#Eval("jobid") %>">
                      <img src="image/<%#Eval("imagepath") %>" alt="" style="height: 200px;width: 342px;">
                    </a>
                  </figure>
                  <div class="item-body">
                    <h3 class="job-title"><a href="Job_Details.aspx?pid=<%#Eval("jobid") %>"><%#Eval("jobtitle") %></a></h3>
                    <div class="adderess"><i class="ti-location-pin"></i><%#Eval("location") %></div>
                  </div>
                </div>
              </div>
              <div class="item-foot">
                <span><i class="ti-calendar"></i><%#Eval("companyname") %></span>
                <span><i class="ti-time"></i><%#Eval("closingdate") %></span>
                <div class="view-iocn">
                  <a href="Job_Details.aspx?pid=<%#Eval("jobid") %>"><i class="ti-arrow-right"></i></a>
                </div>
              </div>
            </div>
          </div>
              </ItemTemplate>
         <FooterTemplate>
            </ul>
        </FooterTemplate>

      </asp:Repeater>

        </div>
      </div>
    </section>
    <!-- Featured Jobs Section End -->

    <!-- Start Purchase Section -->
    <section class="section purchase" data-stellar-background-ratio="0.5">
      <div class="container">
        <div class="row">
          <div class="section-content text-center">
            <h1 class="title-text">
             Looking for a Job
            </h1>
            <p>Join thousand of employers and earn what you deserve!</p>
            <a href="MyResume.aspx" class="btn btn-common">Get Started Now</a>
          </div>
        </div>
      </div>
    </section>
    <!-- End Purchase Section -->
     
    <!-- Blog Section -->
    <section id="blog" class="section">
      <!-- Container Starts -->
      <div class="container">
        <h2 class="section-title">
          Latest News
        </h2>
        <div class="row">
          <div class="col-lg-4 col-md-4 col-sm-12 col-xs-12 blog-item">
            <!-- Blog Item Starts -->
            <div class="blog-item-wrapper">
              <div class="blog-item-img">
                <a href="#">
                  <img src="assets/img/blog/home-items/img1.jpg" alt="">
                </a>                
              </div>
              <div class="blog-item-text">
                <div class="meta-tags">
                  <span class="date"><i class="ti-calendar"></i> Dec 20, 2017</span>
                  <span class="comments"><a href="#"><i class="ti-comment-alt"></i> 5 Comments</a></span>
                </div>
                <a href="#">
                  <h3>
                    Tips to write an impressive resume online for beginner
                  </h3>
                </a>
                <p>
                Lorem ipsum dolor sit amet, consectetur adipisicing elit. Labore praesentium asperiores ad vitae.
                </p>
                <a href="#" class="btn btn-common btn-rm">Read More</a>
              </div>
            </div>
            <!-- Blog Item Wrapper Ends-->
          </div>

          <div class="col-lg-4 col-md-4 col-sm-12 col-xs-12 blog-item">
            <!-- Blog Item Starts -->
            <div class="blog-item-wrapper">
              <div class="blog-item-img">
                <a href="#">
                  <img src="assets/img/blog/home-items/img2.jpg" alt="">
                </a>                
              </div>
              <div class="blog-item-text">
                <div class="meta-tags">
                  <span class="date"><i class="ti-calendar"></i> Jan 20, 2018</span>
                  <span class="comments"><a href="#"><i class="ti-comment-alt"></i> 5 Comments</a></span>
                </div>
                <a href="#">
                  <h3>
                    Let's explore 5 cool new features in JobBoard theme
                  </h3>
                </a>
                <p>
                Lorem ipsum dolor sit amet, consectetur adipisicing elit. Labore praesentium asperiores ad vitae.
                </p>
                <a href="#" class="btn btn-common btn-rm">Read More</a>
              </div>
            </div>
            <!-- Blog Item Wrapper Ends-->
          </div>

          <div class="col-lg-4 col-md-4 col-sm-12 col-xs-12 blog-item">
            <!-- Blog Item Starts -->
            <div class="blog-item-wrapper">
              <div class="blog-item-img">
                <a href="#">
                  <img src="assets/img/blog/home-items/img3.jpg" alt="">
                </a>                
              </div>
              <div class="blog-item-text">
                <div class="meta-tags">
                  <span class="date"><i class="ti-calendar"></i> Mar 20, 2018</span>
                  <span class="comments"><a href="#"><i class="ti-comment-alt"></i> 5 Comments</a></span>
                </div>
                <a href="#">
                  <h3>
                    How to convince recruiters and get your dream job
                  </h3>
                </a>
                <p>
                 Lorem ipsum dolor sit amet, consectetur adipisicing elit. Labore praesentium asperiores ad vitae.
                </p>
                <a href="#" class="btn btn-common btn-rm">Read More</a>
              </div>
            </div>
            <!-- Blog Item Wrapper Ends-->
          </div>
        </div>
      </div>
    </section>
    <!-- blog Section End -->

    <!-- Testimonial Section Start -->
    <section id="testimonial" class="section">
      <div class="container">
        <div class="row">
          <div class="touch-slider" class="owl-carousel owl-theme">
            <div class="item active text-center">  
              <img class="img-member" src="assets/img/testimonial/img1.jpg" alt=""> 
              <div class="client-info">
               <h2 class="client-name">Jessica <span>(Senior Accountant)</span></h2>
              </div>
              <p><i class="fa fa-quote-left quote-left"></i> The team that was assigned to our project... were extremely professional <i class="fa fa-quote-right quote-right"></i><br> throughout the project and assured that the owner expectations were met and <br> often exceeded. </p>
            </div>
            <div class="item text-center">
              <img class="img-member" src="assets/img/testimonial/img2.jpg" alt=""> 
              <div class="client-info">
               <h2 class="client-name">John Doe <span>(Project Menager)</span></h2>
              </div>
              <p><i class="fa fa-quote-left quote-left"></i> The team that was assigned to our project... were extremely professional <i class="fa fa-quote-right quote-right"></i><br> throughout the project and assured that the owner expectations were met and <br> often exceeded. </p>
            </div>
            <div class="item text-center">
              <img class="img-member" src="assets/img/testimonial/img3.jpg" alt=""> 
              <div class="client-info">
                <h2 class="client-name">Helen <span>(Engineer)</span></h2>
              </div>
              <p><i class="fa fa-quote-left quote-left"></i> The team that was assigned to our project... were extremely professional <i class="fa fa-quote-right quote-right"></i><br> throughout the project and assured that the owner expectations were met and <br> often exceeded. </p>
            </div>
          </div>
        </div>
      </div>
    </section>
    <!-- Testimonial Section End -->

    <!-- Clients Section -->
    <section class="clients section">
      <div class="container">
        <h2 class="section-title">
          Clients & Partners
        </h2>
        <div class="row"> 
          <div id="clients-scroller">
            <div class="items">
              <img src="assets/img/clients/img1.png" alt="">
            </div>
            <div class="items">
              <img src="assets/img/clients/img2.png" alt="">
            </div>
            <div class="items">
              <img src="assets/img/clients/img3.png" alt="">
            </div>
            <div class="items">
              <img src="assets/img/clients/img4.png" alt="">
            </div>
            <div class="items">
              <img src="assets/img/clients/img5.png" alt="">
            </div>
            <div class="items">
              <img src="assets/img/clients/img6.png" alt="">
            </div>
            <div class="items">
              <img src="assets/img/clients/img6.png" alt="">
            </div>
            <div class="items">
              <img src="assets/img/clients/img6.png" alt="">
            </div>
          </div>
        </div>
      </div>
    </section>
    <!-- Client Section End -->

     <!-- Counter Section Start -->
    <section id="counter">
      <div class="container">
        <div class="row">
          <div class="col-md-3 col-sm-6 col-xs-12">
            <div class="counting">
              <div class="icon">
                <i class="ti-briefcase"></i>
              </div>
              <div class="desc">                
                <h2>Jobs</h2>
                <h1 class="counter">12050</h1>
              </div>
            </div>
          </div>
          <div class="col-md-3 col-sm-6 col-xs-12">
            <div class="counting">
              <div class="icon">
                <i class="ti-user"></i>
              </div>
              <div class="desc">
                <h2>Members</h2>
                <h1 class="counter">10890</h1>                
              </div>
            </div>
          </div>
          <div class="col-md-3 col-sm-6 col-xs-12">
            <div class="counting">
              <div class="icon">
                <i class="ti-write"></i>
              </div>
              <div class="desc">
                <h2>Resume</h2>
                <h1 class="counter">700</h1>                
              </div>
            </div>
          </div>
          <div class="col-md-3 col-sm-6 col-xs-12">
            <div class="counting">
              <div class="icon">
                <i class="ti-heart"></i>
              </div>
              <div class="desc">
                <h2>Company</h2>
                <h1 class="counter">9050</h1>                
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>
    <!-- Counter Section End -->

    <!-- Infobox Section Start -->
    <section class="infobox section">
      <div class="container">
        <div class="row">
          <div class="col-md-12">
            <div class="info-text">
              <h2>Don't Want To Miss a Thing?</h2>
              <p>Just go to <a href="#">Job Board app</a> to download JobBoard Mini</p>
            </div> 
            <a href="https://appetize.io/app/p0qyz94dexzw8gy0h3bunhqp6g?device=nexus5&scale=75&orientation=portrait&osVersion=6.0&deviceColor=black" class="btn btn-border">Job Board app</a>           
          </div>
        </div>
      </div>
    </section>
    <!-- Infobox Section End -->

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
                  <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Quisque lobortis tincidunt est, et euismod purus suscipit quis. Etiam euismod ornare elementum. Sed ex est, consectetur eget facilisis sed.</p>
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
                  <li><a href="#">Senior Accountant</a></li>
                  <li><a href="#">Frontend Developer</a></li>
                  <li><a href="#">Junior Tester</a></li>
                  <li><a href="#">Project Manager</a></li>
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
              <div class="site-info text-center">
                <p>All Rights reserved &copy; 2019</p>   
              </div>   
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