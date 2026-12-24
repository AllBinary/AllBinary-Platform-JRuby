# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layer

class LayerCaptionResources
    attr_accessor :RESOURCE

    def jfields_org_allbinary_game_layer_LayerCaptionResources
        @RESOURCE = "/unit_message_bubbled_box.png"
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_layer_LayerCaptionResources_instance
    end
    

    def initialize()
        jfields_org_allbinary_game_layer_LayerCaptionResources
    end

    def self.instance()
        LayerCaptionResources.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_layer_LayerCaptionResources_instance) ? @@jfields_org_allbinary_game_layer_LayerCaptionResources_instance : nil
    end

    def self.instance=(value)
        LayerCaptionResources.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_layer_LayerCaptionResources_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_layer_LayerCaptionResources_instance = LayerCaptionResources.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            LayerCaptionResources.java_static_fields
            return LayerCaptionResources.const_get(name, false) if LayerCaptionResources.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    LayerCaptionResources.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

