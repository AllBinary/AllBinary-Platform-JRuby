# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layer.drop

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layer; module Drop

class PlacedLayerFactory
    attr_accessor :list, :basicArrayListUtil

    def jfields_org_allbinary_game_layer_drop_PlacedLayerFactory
        @list = ::Org::Allbinary::Util::BasicArrayListD.new()
        @basicArrayListUtil = ::Org::Allbinary::Util::BasicArrayListUtil.getInstance()
    end
    

    def initialize()
        jfields_org_allbinary_game_layer_drop_PlacedLayerFactory
    end
    

    def clear()
        @list.clear()
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_layer_drop_PlacedLayerFactory_instance
    end
    

    def getSize()
        return @list.size()
    end
    

    def getRandomInstance()
        return @basicArrayListUtil.getRandom(@list)
    end
    

    def add(layerInterfaceFactoryInterface)
        @list.add(layerInterfaceFactoryInterface)
    end

    def self.instance()
        PlacedLayerFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_layer_drop_PlacedLayerFactory_instance) ? @@jfields_org_allbinary_game_layer_drop_PlacedLayerFactory_instance : nil
    end

    def self.instance=(value)
        PlacedLayerFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_layer_drop_PlacedLayerFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_layer_drop_PlacedLayerFactory_instance = PlacedLayerFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            PlacedLayerFactory.java_static_fields
            return PlacedLayerFactory.const_get(name, false) if PlacedLayerFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Layer; autoload :AllBinaryLayerFactoryInterface, "org/allbinary/layer/AllBinaryLayerFactoryInterface" unless const_defined?(:AllBinaryLayerFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListUtil, "org/allbinary/util/BasicArrayListUtil" unless const_defined?(:BasicArrayListUtil, false); end; end; end

begin
    PlacedLayerFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

