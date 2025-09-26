package in.thrivesup.clt;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.Date;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.cfg.Configuration;

import in.thrivesup.connection.FactoryProvider;
import in.thrivesup.dto.Note;

@WebServlet("/SaveNoteClt")
public class SaveNoteClt extends HttpServlet {
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
			}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.setContentType("text/html");

		String title = request.getParameter("title");
		String content = request.getParameter("content");
		
		Note n = new Note(title,content,new Date());
		
		Session session = new Configuration().configure("in/thrivesup/resources/hibernate.cfg.xml").buildSessionFactory().openSession();
		Transaction t = session.beginTransaction();
		session.save(n);
		t.commit();
		session.close();
		
		
		response.sendRedirect("SaveNotes.jsp");

	}

}
