module Plugins
  module CamaPlandalf
    module MainHelper
      DESCRIPTIONS = {
        'plandalf_buy_button' => "Open a Checkout with a Buy button. [plandalf_buy_button link='course']",
        'plandalf_checkout' => "Take payment on this page. [plandalf_checkout link='course']",
        'plandalf_deadline_timer' => "Show a Deadline timer with your shop host. [plandalf_deadline_timer slug='spring']"
      }.freeze

      def plandalf_options(args)
        args[:links] << link_to('Settings', admin_plugins_cama_plandalf_settings_path)
      end

      def plandalf_register
        DESCRIPTIONS.each do |key, description|
          shortcode_add(key, lambda do |attrs, args|
            next args[:shortcode] unless args[:owner].is_a?(CamaleonCms::PostDecorator)
            next '' unless plandalf_shop

            slug = attrs.delete(key == 'plandalf_deadline_timer' ? 'slug' : 'link')
            html = ::CamaPlandalf.render(key, slug, attrs, plandalf_shop[1], 'Post')
            plandalf_script
            html.gsub('\\') { '&#92;' }
          rescue ArgumentError
            ''
          end, description)
        end
      end

      def plandalf_sitewide
        plandalf_script if plandalf_shop&.last
      end

      private

      def plandalf_shop
        @plandalf_shop ||= ::CamaPlandalf.settings(current_site.plugins.active.find_by!(slug: 'cama_plandalf'))
      rescue ArgumentError
        nil
      end

      def plandalf_script
        return if @plandalf_loaded

        nonce = respond_to?(:content_security_policy_nonce) ? content_security_policy_nonce : nil
        tag = helpers.javascript_include_tag("https://#{plandalf_shop.first}/js/plandalf-sdk.js",
                                             async: true, nonce: nonce, skip_pipeline: true)
        append_pre_asset_content(tag)
        @plandalf_loaded = true
      end
    end
  end
end
