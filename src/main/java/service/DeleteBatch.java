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
@WebServlet("/deletebatch")
public class DeleteBatch extends HttpServlet {
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	int id = Integer.parseInt(req.getParameter("id"));
	try {
		Class.forName("com.mysql.cj.jdbc.Driver");
		Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/studentmanagementsystem","root","Anush@8688");
		PreparedStatement ps1 = con.prepareStatement(
			    "DELETE FROM combination WHERE batch_id=?");
			ps1.setInt(1, id);
			ps1.executeUpdate();

			PreparedStatement ps2 = con.prepareStatement(
			    "DELETE FROM batch WHERE id=?");
			ps2.setInt(1, id);

			int res = ps2.executeUpdate();
		
		
		if(res==1) {
			resp.sendRedirect("curdbatch.jsp");
		}else {
			resp.sendRedirect("loginpage.jsp");
		}
		
	} catch (ClassNotFoundException | SQLException e) {
		// TODO Auto-generated catch block
		e.printStackTrace();
	}

	}
}
	
