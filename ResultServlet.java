package com.exam;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.sql.*;

@WebServlet("/ResultServlet")
public class ResultServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int score = 0;

        try {
            Connection con = DBConnection.getConnection();
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("SELECT * FROM questions");

            while(rs.next()) {
                String correct = rs.getString("answer");
                String userAns = request.getParameter("q" + rs.getInt("id"));

                if(correct.equals(userAns)) {
                    score++;
                }
            }

            response.getWriter().println("Your Score: " + score);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}