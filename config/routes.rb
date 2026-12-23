Rails.application.routes.draw do
  scope PluginRoutes.system_info['relative_url_root'] do
    scope :admin, as: 'admin', path: PluginRoutes.system_info['admin_path_name'] do
      namespace :plugins do
        namespace :cama_plandalf do
          get 'settings', to: 'admin#settings'
          post 'settings', to: 'admin#save_settings'
        end
      end
    end
  end
end
