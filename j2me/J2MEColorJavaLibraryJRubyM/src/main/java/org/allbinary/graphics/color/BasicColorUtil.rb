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
# package org.allbinary.graphics.color

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Graphics; module Color

class BasicColorUtil
    attr_accessor :ZERO_ARRAY, :ALPHA, :isAlpha, :ffOpaque

    def jfields_org_allbinary_graphics_color_BasicColorUtil
        @ZERO_ARRAY = Array.new(0, nil)
        @ALPHA = (0xFF000000 - 0x100000000)
        @isAlpha = true
        @ffOpaque = true
    end

    def initialize
        jfields_org_allbinary_graphics_color_BasicColorUtil
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_graphics_color_BasicColorUtil_instance
    end
    

    def getRGB(red, green, blue)
        value = 0
        if @isAlpha
            if @ffOpaque
                value = @ALPHA
            end
        end
        value = (((((red) << ((16) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | value
        value = (((((green) << ((8) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | value
        value = blue | value
        return value
    end
    

    def getARGB(alphaValue, r, g, b)
        return ((((((((((alphaValue) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) & @ALPHA) + ((((((r) << ((16) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) & 0x00FF0000) + ((((((g) << ((8) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) & 0x0000FF00) + (b & 0x000000FF)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    def get(alphaValue, color)
        return ((((((((((alphaValue) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) & @ALPHA) + color) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    def invert(color)
        return (((((0xFFFFFF - color) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) | @ALPHA
    end

    def self.instance()
        BasicColorUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_graphics_color_BasicColorUtil_instance) ? @@jfields_org_allbinary_graphics_color_BasicColorUtil_instance : nil
    end

    def self.instance=(value)
        BasicColorUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_graphics_color_BasicColorUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_graphics_color_BasicColorUtil_instance = BasicColorUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            BasicColorUtil.java_static_fields
            return BasicColorUtil.const_get(name, false) if BasicColorUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false)

begin
    BasicColorUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

