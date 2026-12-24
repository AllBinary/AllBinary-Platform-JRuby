# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.geological.resources

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layer; module Geological; module Resources

class GeologicalResourceInfoHudPaintableSingleton
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_layer_geological_resources_GeologicalResourceInfoHudPaintableSingleton_instance
    end

    def self.instance()
        GeologicalResourceInfoHudPaintableSingleton.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_layer_geological_resources_GeologicalResourceInfoHudPaintableSingleton_instance) ? @@jfields_org_allbinary_game_layer_geological_resources_GeologicalResourceInfoHudPaintableSingleton_instance : nil
    end

    def self.instance=(value)
        GeologicalResourceInfoHudPaintableSingleton.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_layer_geological_resources_GeologicalResourceInfoHudPaintableSingleton_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_layer_geological_resources_GeologicalResourceInfoHudPaintableSingleton_instance = GeologicalResourceInfoHudPaintable.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GeologicalResourceInfoHudPaintableSingleton.java_static_fields
            return GeologicalResourceInfoHudPaintableSingleton.const_get(name, false) if GeologicalResourceInfoHudPaintableSingleton.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :GeologicalResourceInfoHudPaintable, "org/allbinary/game/layer/geological/resources/GeologicalResourceInfoHudPaintable" unless const_defined?(:GeologicalResourceInfoHudPaintable, false)

begin
    GeologicalResourceInfoHudPaintableSingleton.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

