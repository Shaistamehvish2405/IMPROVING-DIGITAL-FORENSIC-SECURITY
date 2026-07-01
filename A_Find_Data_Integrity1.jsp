<%@ page import="java.sql.*" %>
<%@ include file="connect.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml"><head>
<title>Data Dynamic</title>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<link href="css/style.css" rel="stylesheet" type="text/css" />
<link rel="stylesheet" type="text/css" href="css/coin-slider.css" />
<script type="text/javascript" src="js/cufon-yui.js"></script>
<script type="text/javascript" src="js/cufon-aller.js"></script>
<script type="text/javascript" src="js/jquery-1.4.2.min.js"></script>
<script type="text/javascript" src="js/script.js"></script>
<script type="text/javascript" src="js/coin-slider.min.js"></script>
<script language="javascript" type='text/javascript'>
function loadFileAsText()
{
	var fileToLoad = document.getElementById("file").files[0];

	var fileReader = new FileReader();
	fileReader.onload = function(fileLoadedEvent) 
	{
		var textFromFileLoaded = fileLoadedEvent.target.result;
		document.getElementById("textarea").value = textFromFileLoaded;
	};
	fileReader.readAsText(fileToLoad, "UTF-8");
}
</script>


<style type="text/css">
<!--
.style1 {font-size: 24px}
.style2 {color: #FF0000}
-->
</style>
</head>
<body>
<div class="main">
  <div class="header">
    <div class="header_resize">
	<div class="logo style1">
        
      </div>
      <div class="menu_nav">
        <ul>
          <li><a href="index.html"><span>Home </span></a></li>
         
        </ul>
      </div>
      <div class="clr"></div>
      <div class="slider">
        <div id="coin-slider"> <a href="#"><img src="images/slide1.jpg" width="960" height="320" alt="" /> </a> <a href="#"><img src="images/slide2.jpg" width="960" height="320" alt="" /> </a> <a href="#"><img src="images/slide3.jpg" width="960" height="320" alt="" /> </a> </div>
        <div class="clr"></div>
      </div>
      <div class="clr"></div>
    </div>
  </div>
  <div>
    <div class="content_resize">
      <div class="mainbar">
        <div class="article">
          <h2><span class="style2 style5"><strong>Data Verification for Digital Forensic Security  !!! </strong></span></h2>
          <p>&nbsp;</p>
          <div>


<%

	
  		String fid = request.getParameter("fid");

   		try {
	   	    String mac1,mac2; 
		   	String query1="";
			String query2="";
			
			query1="select Hc from backup where Pid='"+fid+"' "; 
			
			
			
            Statement st1=connection.createStatement();
            ResultSet rs1=st1.executeQuery(query1);
	   if ( rs1.next() )
	      {
		    mac1=rs1.getString(1);
		   
		   query2="select Hc from datasets where Pid='"+fid+"' "; 
		    Statement st2=connection.createStatement();
		 
            ResultSet rs2=st2.executeQuery(query2);
	   if ( rs2.next() )
	      {
		   mac2=rs2.getString(1);
		   
		   if(mac1.equalsIgnoreCase(mac2))
		   {
		
		  %>
<h1>  <%=fid%>  ---- Data ---  <span class="style2">is Safe</span></h1>
<a href="A_Find_Data_Integrity.jsp">Back</a></br>

		  <%
		   }
		   else
		   {%>
		   <h1> <%=fid%>  ---- Data ---<span class="style2">is Not Safe</span></h1>
		   <a href="A_Find_Data_Integrity.jsp">Back</a></br>
		   <%
		   }
		    
		   
		   }}
		   else
		   {%>
		   <h1 class="style2"> File Id exist !!! </h1>
<a href="A_Find_Data_Integrity.jsp">Back</a></br> <%
		   }
		    
       	}
      	catch(Exception e)
     	{
			out.println(e.getMessage());
   		}
   		//response.sendRedirect("O_VerifyBlock1.jsp");  
	%>


</div>
          <div align="justify"></div>
          <div class="clr"></div>
        </div>
        <p class="pages">&nbsp;</p>
      </div>
      <div class="sidebar">
        <div class="searchform"></div>
        <div class="clr"></div>
      </div>
      <div class="clr"></div>
    </div>
  </div>
  <div class="fbg"></div>
  <div class="footer">
    <div class="footer_resize">
      <div style="clear:both;"></div>
    </div>
  </div>
</div>
<div align=center></div>
</body>
</html>
