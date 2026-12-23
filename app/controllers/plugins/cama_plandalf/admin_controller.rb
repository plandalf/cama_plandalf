module Plugins
  module CamaPlandalf
    class AdminController < CamaleonCms::Apps::PluginsAdminController
      def settings
        @host = @plugin.get_option('host', 'admin.plandalf.dev')
        @mode = @plugin.get_option('mode', 'live')
        @every = @plugin.get_option('every', '0').to_s == '1'
      end

      def save_settings
        @host = params[:host].to_s.strip.downcase
        @mode = params[:mode].to_s
        @every = params[:every] == '1'
        ::CamaPlandalf.validate(@host, @mode, @every)
        @plugin.set_options('host' => @host, 'mode' => @mode, 'every' => @every ? '1' : '0')
        redirect_to admin_plugins_cama_plandalf_settings_path, notice: 'Settings saved'
      rescue ArgumentError
        flash.now[:error] = 'Enter a host ending in .plandalf.dev and select Live or Test.'
        render :settings, status: :unprocessable_entity
      end
    end
  end
end
