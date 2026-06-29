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
import javax.servlet.http.HttpSession;
@WebServlet("/remove")
public class Delete extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        System.out.println("Delete servlet called");

        HttpSession session = req.getSession(false);

        if (session == null) {
            System.out.println("Session is null");
            return;
        }

        Integer id = (Integer) session.getAttribute("id");

        System.out.println("ID = " + id);

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/studentmanagementsystem",
                    "root",
                    "Anush@8688");

            PreparedStatement ps1 = con.prepareStatement(
            	    "DELETE FROM combination WHERE user_id=?");
            	ps1.setInt(1, id);
            	ps1.executeUpdate();

            	PreparedStatement ps2 = con.prepareStatement(
            	    "DELETE FROM user WHERE id=?");
            	ps2.setInt(1, id);

            	int res = ps2.executeUpdate();


            System.out.println("Rows deleted = " + res);

            if (res == 1) {
                session.invalidate();
                resp.sendRedirect("Signup.html");
            } else {
                resp.getWriter().println("Delete failed");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}