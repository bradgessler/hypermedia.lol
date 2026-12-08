# hypermedia.lol moved to bradgessler.com. Every page here renders as a
# redirect to its new home (see layouts/layout.html.erb and demo.html.erb):
# a canonical link plus an instant meta refresh, which search engines treat
# as a permanent move. GitHub Pages can't send real HTTP redirects.
module RedirectHelper
  NEW_HOME = "https://bradgessler.com"

  def redirect_url(page = current_page)
    path = page.request_path
    case path
    when %r{\A/articles/(.+?)/?\z} then "#{NEW_HOME}/articles/#{$1}/"
    when %r{\A/demos/(.+?)/?\z} then "#{NEW_HOME}/articles/demos/#{$1}/"
    else "#{NEW_HOME}/articles/"
    end
  end
end
