class ApplicationMailbox < ActionMailbox::Base
  routing (/^post@/i) => :inbound_post
end
