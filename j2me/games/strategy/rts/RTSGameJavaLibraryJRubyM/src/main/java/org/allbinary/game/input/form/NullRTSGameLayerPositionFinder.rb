# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.input.form

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/input/LayerPositionFinderInterface"

module ::Org; module Allbinary; module Game; module Input; module Form

class NullRTSGameLayerPositionFinder
    include ::Org::Allbinary::Game::Input::LayerPositionFinderInterface
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_input_form_NullRTSGameLayerPositionFinder_instance
    end
    

    def initialize()
    end
    

    def getLayerInterface(geographicMapCellPosition)
        layerInterface = ::Org::Allbinary::Media::Graphics::Geography::Map::Drop::DropCellPositionHistory.getInstance().getLayerInterface(geographicMapCellPosition)
        return layerInterface
    end
    java_overload :getLayerInterface, 1

    def self.instance()
        NullRTSGameLayerPositionFinder.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_input_form_NullRTSGameLayerPositionFinder_instance) ? @@jfields_org_allbinary_game_input_form_NullRTSGameLayerPositionFinder_instance : nil
    end

    def self.instance=(value)
        NullRTSGameLayerPositionFinder.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_input_form_NullRTSGameLayerPositionFinder_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_input_form_NullRTSGameLayerPositionFinder_instance = NullRTSGameLayerPositionFinder.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            NullRTSGameLayerPositionFinder.java_static_fields
            return NullRTSGameLayerPositionFinder.const_get(name, false) if NullRTSGameLayerPositionFinder.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Layer; autoload :AllBinaryLayer, "org/allbinary/layer/AllBinaryLayer" unless const_defined?(:AllBinaryLayer, false); end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :GeographicMapCellPosition, "org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" unless const_defined?(:GeographicMapCellPosition, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; module Drop; autoload :DropCellPositionHistory, "org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory" unless const_defined?(:DropCellPositionHistory, false); end; end; end; end; end; end; end

begin
    NullRTSGameLayerPositionFinder.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

