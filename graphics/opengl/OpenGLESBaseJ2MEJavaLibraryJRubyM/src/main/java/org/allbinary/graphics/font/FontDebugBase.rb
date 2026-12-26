# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.graphics.font

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Graphics; module Font

#OpenGLESBaseJ2MEJavaLibrary
class FontDebugBase
    attr_accessor :SET_FONT

    def jfields_org_allbinary_graphics_font_FontDebugBase
        @SET_FONT = "setFont"
    end

    def initialize
        jfields_org_allbinary_graphics_font_FontDebugBase
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_graphics_font_FontDebugBase_instanceBase
    end
    

    def debugMetrics(currentFont, convertedTextSize, displayMetrics, stringBuffer)
        convertedTextSize = convertedTextSize.to_f
    end
    

    def debugDpi(densityDpi, stringBuffer)
    end
    

    def debugDimension(currentFont, convertedTextSize, longestDimensionTotalPixels, stringBuffer)
        convertedTextSize = convertedTextSize.to_f
    end

    def self.instanceBase()
        FontDebugBase.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_graphics_font_FontDebugBase_instanceBase) ? @@jfields_org_allbinary_graphics_font_FontDebugBase_instanceBase : nil
    end

    def self.instanceBase=(value)
        FontDebugBase.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_graphics_font_FontDebugBase_instanceBase = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_graphics_font_FontDebugBase_instanceBase = FontDebugBase.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            FontDebugBase.java_static_fields
            return FontDebugBase.const_get(name, false) if FontDebugBase.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Font, "javax/microedition/lcdui/Font" unless const_defined?(:Font, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end

begin
    FontDebugBase.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

