package in.thrivesup.clt;

import java.io.IOException;
import java.util.Date;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.hibernate.Session;
import org.hibernate.Transaction;

import in.thrivesup.connection.FactoryProvider;
import in.thrivesup.dto.Note;

@WebServlet("/UpdateNoteClt")
public class UpdateNoteClt extends HttpServlet {
	
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		int id = Integer.parseInt(request.getParameter("id").trim());
		String t = request.getParameter("title");
		String c = request.getParameter("content");
		
		Session s = FactoryProvider.getSessionFactory().openSession();
		Transaction tr = s.beginTransaction();
		
		Note n = s.get(Note.class,id);
		n.setTitle(t);
		n.setContent(c);
		n.setAddDate(new Date());
		s.save(n);
		tr.commit();
		s.close();
		
		response.sendRedirect("all_Notes.jsp");
		
	}

}
