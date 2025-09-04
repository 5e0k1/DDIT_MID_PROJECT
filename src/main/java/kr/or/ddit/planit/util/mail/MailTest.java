package kr.or.ddit.planit.util.mail;

import java.io.UnsupportedEncodingException;
import java.util.Properties;

import javax.mail.Authenticator;
import javax.mail.Message;
import javax.mail.MessagingException;
import javax.mail.PasswordAuthentication;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.AddressException;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;

public class MailTest {
	static Properties prop;
	static Session session;
	static MimeMessage message;

//	public static void main(String[] args) {
//		// 메일전송 메소드 만들어서 호출
//		String title = "<제목>";
//		String msg = "<보낼 메시지>";
//		generateAndSendEmail(title, msg);
//
//		// 전송완료시 출력
//		System.out.println("ㄱㄱㄱㄱ");
//	}

	public static void generateAndSendEmail(String title, String msg, String email) throws UnsupportedEncodingException {
		final String user = "보낼사람 이메일 주소(네이버)";
		final String pw = MailPw.getPw();

		// step1 프로퍼티 생성

		prop = new Properties();
		// host - smtp.gmail.com / smtp.naver.com
		prop.put("mail.smtp.host", "smtp.naver.com");
		// port - gmail : 465 / naver : 587
		prop.put("mail.smtp.port", 465);
		prop.put("mail.smtp.auth", "true");
		prop.put("mail.smtp.ssl.enable", "true");
		prop.put("mail.smtp.ssl.trust", "smtp.naver.com");

		// step2 세션 설정
		session = Session.getDefaultInstance(prop, new Authenticator() {
			@Override
			protected PasswordAuthentication getPasswordAuthentication() {
				return new PasswordAuthentication(user, pw);
			}
		});

		// step3 메세지 작성

		try {
			MimeMessage message = new MimeMessage(session);
			message.setFrom(new InternetAddress(user, "PLANIT", "UTF-8"));

			// 수신자 메일 주소
			message.addRecipient(Message.RecipientType.TO, new InternetAddress(email));

			// Subject 제목
			message.setSubject(title, "UTF-8");

			// Text 내용
			message.setContent(msg, "text/html; charset=UTF-8");

			Transport.send(message);
			System.out.println("메시지 전송");


		} catch (AddressException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (MessagingException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}

}
