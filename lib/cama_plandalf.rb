require_relative 'markup'

module CamaPlandalf
  class Engine < ::Rails::Engine
    initializer 'cama_plandalf.register' do
      CamaleonCms::ShortcodeRegistry.register(*CamaPlandalf::OPTIONS.keys)
    end
  end
end
