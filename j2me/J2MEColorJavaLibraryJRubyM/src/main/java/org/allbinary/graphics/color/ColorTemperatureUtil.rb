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

class ColorTemperatureUtil
    attr_accessor :basicColorFactory

    def jfields_org_allbinary_graphics_color_ColorTemperatureUtil
        @basicColorFactory = BasicColorFactory.getInstance()
    end

    def initialize
        jfields_org_allbinary_graphics_color_ColorTemperatureUtil
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_graphics_color_ColorTemperatureUtil_instance
    end
    

    def getBasicColor(thirdTemp)
        basicColor = @basicColorFactory.RED
        if thirdTemp > 3700
            basicColor = @basicColorFactory.PURPLE
        elsif thirdTemp > 3200
            basicColor = @basicColorFactory.BLUE
        elsif thirdTemp > 2700
            basicColor = @basicColorFactory.PUCE
        elsif thirdTemp > 2200
            basicColor = @basicColorFactory.WHITE
        elsif thirdTemp > 1700
            basicColor = @basicColorFactory.GREEN
        elsif thirdTemp > 1200
            basicColor = @basicColorFactory.YELLOW
        elsif thirdTemp > 700
            basicColor = @basicColorFactory.ORANGE
        end
        return basicColor
    end

    def self.instance()
        ColorTemperatureUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_graphics_color_ColorTemperatureUtil_instance) ? @@jfields_org_allbinary_graphics_color_ColorTemperatureUtil_instance : nil
    end

    def self.instance=(value)
        ColorTemperatureUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_graphics_color_ColorTemperatureUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_graphics_color_ColorTemperatureUtil_instance = ColorTemperatureUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ColorTemperatureUtil.java_static_fields
            return ColorTemperatureUtil.const_get(name, false) if ColorTemperatureUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false)
autoload :BasicColorFactory, "org/allbinary/graphics/color/BasicColorFactory" unless const_defined?(:BasicColorFactory, false)

begin
    ColorTemperatureUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

