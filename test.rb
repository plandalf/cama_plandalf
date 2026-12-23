require_relative 'lib/markup'
require_relative 'app/helpers/plugins/cama_plandalf/main_helper'

def check(value)
  raise caller.first unless value
end

shop = Struct.new(:every) do
  def get_option(key, fallback)
    key == 'every' ? every : fallback
  end
end
check(CamaPlandalf.settings(shop.new(1)).last)
check(!CamaPlandalf.settings(shop.new(0)).last)
%w[plandalf.dev shop.plandalf.dev.bad -x.plandalf.dev].each do |host|
  begin
    CamaPlandalf.validate(host, 'live', false)
    raise 'accepted invalid host'
  rescue ArgumentError
  end
end
button = CamaPlandalf.render('plandalf_buy_button', 'https://shop.example/a/slug/?a=b',
                             {label: '<x>', css: '"', timer: 'sale', align: 'center'}, 'test', 'page')
%w[&lt;x&gt; &quot; present="slug" mode="test" apply-promo="sale" text-align:center].each do |text|
  check(button.include?(text))
end
%w[../bad x! https://example.org/].each do |link|
  begin
    CamaPlandalf.render('plandalf_checkout', link, {}, 'live', 'file')
    raise 'accepted invalid link'
  rescue ArgumentError => e
    check(e.message.include?('file'))
  end
end
module CamaleonCms
  class PostDecorator; end
end
class Registration
  include Plugins::CamaPlandalf::MainHelper
  def shortcode_add(key, handler, description)
    check(!description.empty?)
    text = "[#{key} link='visitor']"
    check(handler.call({}, owner: Object.new, shortcode: text) == text)
  end
end
Registration.new.plandalf_register
puts 'OK'
