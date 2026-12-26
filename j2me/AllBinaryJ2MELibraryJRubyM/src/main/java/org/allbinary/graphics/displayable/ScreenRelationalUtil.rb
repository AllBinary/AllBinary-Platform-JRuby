# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.graphics.displayable

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Graphics; module Displayable

class ScreenRelationalUtil
    

    def self.getInstance()
        return @@jfields_org_allbinary_graphics_displayable_ScreenRelationalUtil_instance
    end
    

    def getScaleImage(image)
        return self.getScaleWH(image.getWidth(), image.getHeight())
    end
    

    def getScaleWH(aWidth, aHeight)
        return self.getScaleWHA(aWidth, aHeight, 20)
    end
    

    def getScaleWHA(aWidth, aHeight, add)
        displayInfoSingleton = DisplayInfoSingleton.getInstance()
        last = displayInfoSingleton.getLast()
        width = (last[displayInfoSingleton.WIDTH]).to_f
        height = (last[displayInfoSingleton.HEIGHT]).to_f
        largestSize = width
        if largestSize < height
            largestSize = height
        end
        scale = (largestSize) / (aWidth).to_f
        return scale
    end
    

    def getScaledHeight(aWidth, aHeight)
        return ((self.getScaleWH(aWidth, aHeight) * (aHeight).to_f)).java_d2i
    end
    

    def getScaledHeightAdd(aWidth, aHeight, add)
        return ((self.getScaleWHA(aWidth, aHeight, add) * (aHeight).to_f)).java_d2i
    end

    def self.instance()
        ScreenRelationalUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_graphics_displayable_ScreenRelationalUtil_instance) ? @@jfields_org_allbinary_graphics_displayable_ScreenRelationalUtil_instance : nil
    end

    def self.instance=(value)
        ScreenRelationalUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_graphics_displayable_ScreenRelationalUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_graphics_displayable_ScreenRelationalUtil_instance = ScreenRelationalUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ScreenRelationalUtil.java_static_fields
            return ScreenRelationalUtil.const_get(name, false) if ScreenRelationalUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
autoload :DisplayInfoSingleton, "org/allbinary/graphics/displayable/DisplayInfoSingleton" unless const_defined?(:DisplayInfoSingleton, false)

begin
    ScreenRelationalUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

