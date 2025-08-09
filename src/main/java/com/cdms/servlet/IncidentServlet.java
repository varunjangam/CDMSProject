package com.cdms.servlet;

import com.cdms.util.DBConnection;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.*;
import javax.servlet.http.*;

public class IncidentServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        List<String[]> incidents = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT id, title, description, status, created_at FROM incidents";
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery(sql);

            while (rs.next()) {
                String[] row = new String[5];
                row[0] = String.valueOf(rs.getInt("id"));
                row[1] = rs.getString("title");
                row[2] = rs.getString("description");
                row[3] = rs.getString("status");
                row[4] = rs.getString("created_at");
                incidents.add(row);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        request.setAttribute("incidents", incidents);
        RequestDispatcher dispatcher = request.getRequestDispatcher("incidents.jsp");
        dispatcher.forward(request, response);
    }
}
