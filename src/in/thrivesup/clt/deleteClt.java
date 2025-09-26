package in.thrivesup.clt;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.hibernate.Session;

import in.thrivesup.connection.FactoryProvider;
import in.thrivesup.dto.Note;
@WebServlet("/deleteClt")
public class deleteClt extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("note_id").trim());

            Session s = FactoryProvider.getSessionFactory().openSession();
            org.hibernate.Transaction tx = s.beginTransaction();

            Note n = (Note) s.get(Note.class, id);
            
            if (n != null) {
                s.delete(n);
                tx.commit();
                
            } else {
                System.out.println("No note found with id: " + id);
            }

            s.close();
            response.sendRedirect("all_Notes.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp"); // optional: show custom error page
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
