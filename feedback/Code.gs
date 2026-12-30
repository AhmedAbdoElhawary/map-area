/**
 * Sends the messages from "Help & feedback" in the app to my email.
 *
 * 1. Make a new project on script.google.com and paste this file in it.
 * 2. Deploy > New deployment > Web app. Execute as "Me", access "Anyone".
 * 3. Copy the link that ends with /exec to scriptUrl in FeedbackViewModel.swift.
 */
function doPost(e) {
  const { message, email, app, ios } = JSON.parse(e.postData.contents);

  const mail = {
    to: Session.getEffectiveUser().getEmail(),
    subject: "Plotwise feedback",
    body: [
      message.slice(0, 5000),
      "",
      `Email: ${(email || "none").slice(0, 200)}`,
      `App: ${(app || "").slice(0, 20)}, iOS: ${(ios || "").slice(0, 20)}`,
    ].join("\n"),
  };
  // a wrong email in replyTo throws, and the message is lost
  if (/^[^\s@,]+@[^\s@,]+\.[^\s@,]+$/.test(email)) mail.replyTo = email;

  MailApp.sendEmail(mail);
  return ContentService.createTextOutput("ok");
}
