package com.cdms.servlet;

import com.cdms.util.DBConnection;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ListIncidentsServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<String[]> incidents = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT id, title, description, status, created_at FROM incidents";
            PreparedStatement stmt = conn.prepareStatement(sql);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                String[] incident = new String[5];
                incident[0] = String.valueOf(rs.getInt("id"));
                incident[1] = rs.getString("title");
                incident[2] = rs.getString("description");
                incident[3] = rs.getString("status");
                incident[4] = rs.getTimestamp("created_at").toString();
                incidents.add(incident);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        request.setAttribute("incidents", incidents);
        RequestDispatcher dispatcher = request.getRequestDispatcher("incidents.jsp");
        dispatcher.forward(request, response);
    }
}
