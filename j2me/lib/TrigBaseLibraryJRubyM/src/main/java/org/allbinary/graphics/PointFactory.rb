#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# require "jsinterop/annotations/JsType"
# require "jsinterop/annotations/JsMethod"
# require "jsinterop/annotations/JsConstructor"
# require "jsinterop/annotations/JsProperty"

module ::Org; module Allbinary; module Graphics

class PointFactory
    attr_accessor :ZERO_ZERO

    def jfields_org_allbinary_graphics_PointFactory
        @ZERO_ZERO = self.createXYZ(0, 0, 0)
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_graphics_PointFactory_instance
    end
    

    def init()
    end
    

    def initialize()
        jfields_org_allbinary_graphics_PointFactory
    end
    

    def createXY(x, y)
        return GPoint.new(x, y, 0)
    end
    

    def createXYZ(x, y, z)
        return GPoint.new(x, y, z)
    end

    def self.instance()
        PointFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_graphics_PointFactory_instance) ? @@jfields_org_allbinary_graphics_PointFactory_instance : nil
    end

    def self.instance=(value)
        PointFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_graphics_PointFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_graphics_PointFactory_instance = PointFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            PointFactory.java_static_fields
            return PointFactory.const_get(name, false) if PointFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :GPoint, "org/allbinary/graphics/GPoint" unless const_defined?(:GPoint, false)

begin
    PointFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

