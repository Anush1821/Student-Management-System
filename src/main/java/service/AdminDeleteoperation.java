package service;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
@WebServlet("/admindeleteoperation")
public class AdminDeleteoperation extends HttpServlet{
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		
int id = Integer.parseInt(req.getParameter("id"));
String role= req.getParameter("role");
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/studentmanagementsystem","root","Anush@8688");
			PreparedStatement ps = con.prepareStatement("delete from user where id=?");
			ps.setInt(1, id);
			
			int res = ps.executeUpdate();
			if(res==1 && role.equals("student") ) {
				resp.sendRedirect("curdstudent.jsp");
			}else if(res==1 && role.equals("hr")) {
				resp.sendRedirect("curdhr.jsp");
				
			}else if(res==1 && role.equals("trainer")) {
				resp.sendRedirect("curdtrainer.jsp");
			}
			
			else {
				resp.sendRedirect("curdstudent.jsp");
			}
			
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
	}

}
