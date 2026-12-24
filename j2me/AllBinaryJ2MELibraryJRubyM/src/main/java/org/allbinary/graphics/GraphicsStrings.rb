# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.graphics

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Graphics

class GraphicsStrings
    attr_accessor :ANIMATION, :ANGLE, :MOVEMENT_ANGLE, :ROTATION, :OPACITY, :HTML, :WIDTH, :HEIGHT

    def jfields_org_allbinary_graphics_GraphicsStrings
        @ANIMATION = "animation"
        @ANGLE = "angle"
        @MOVEMENT_ANGLE = "movement_angle"
        @ROTATION = "rotation"
        @OPACITY = "opacity"
        @HTML = "HTML"
        @WIDTH = "width"
        @HEIGHT = "height"
    end

    def initialize
        jfields_org_allbinary_graphics_GraphicsStrings
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_graphics_GraphicsStrings_instance
    end

    def self.instance()
        GraphicsStrings.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_graphics_GraphicsStrings_instance) ? @@jfields_org_allbinary_graphics_GraphicsStrings_instance : nil
    end

    def self.instance=(value)
        GraphicsStrings.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_graphics_GraphicsStrings_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_graphics_GraphicsStrings_instance = GraphicsStrings.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GraphicsStrings.java_static_fields
            return GraphicsStrings.const_get(name, false) if GraphicsStrings.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    GraphicsStrings.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

