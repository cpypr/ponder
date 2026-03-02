class InboundPostMailbox < ApplicationMailbox
  ADMIN_EMAIL = "cris.pijper@gmail.com"

  def process
    return unless mail.from.include?(ADMIN_EMAIL)

    post = Post.new(
      title: mail.subject,
      body: mail.body.decoded.strip.truncate(280)
    )

    if mail.attachments.any?
      mail.attachments.first(3).each do |attachment|
        if attachment.content_type.start_with?("image/")
          post.images.attach(
            io: StringIO.new(attachment.body.to_s),
            filename: attachment.filename,
            content_type: attachment.content_type
          )
        end
      end
    end

    post.save!
  end
end
