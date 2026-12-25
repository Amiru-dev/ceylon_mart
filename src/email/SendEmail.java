package email;

import java.util.Properties;
import javax.mail.Authenticator;
import javax.mail.Message;
import javax.mail.PasswordAuthentication;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;
import util.Env;

public class SendEmail {

    public static void sendEmail(String to, String subject, String messageText) throws Exception {

        String from = Env.get("SMTP_EMAIL");
        String password = Env.get("SMTP_APP_PASSWORD");
        if (from == null || from.isBlank() || password == null || password.isBlank()) {
            throw new IllegalStateException("Set SMTP_EMAIL and SMTP_APP_PASSWORD in .env or environment variables before sending email");
        }

        String host = Env.get("SMTP_HOST", "smtp.gmail.com");
        String port = Env.get("SMTP_PORT", "465");

        Properties properties = System.getProperties();
        properties.put("mail.smtp.host", host);
        properties.put("mail.smtp.port", port);
        properties.put("mail.smtp.auth", "true");
        properties.put("mail.smtp.ssl.enable", "true");
        properties.put("mail.smtp.connectiontimeout", "10000");
        properties.put("mail.smtp.timeout", "10000");
        properties.put("mail.smtp.writetimeout", "10000");

        // Create a session with authentication
        Session session = Session.getInstance(properties, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(from, password);
            }
        });

        // Create the message
        MimeMessage message = new MimeMessage(session);
        message.setFrom(new InternetAddress(from));
        message.addRecipient(Message.RecipientType.TO, new InternetAddress(to));
        message.setSubject(subject);
        message.setText(messageText);

        // Send the email
        Transport.send(message);
    }
}
