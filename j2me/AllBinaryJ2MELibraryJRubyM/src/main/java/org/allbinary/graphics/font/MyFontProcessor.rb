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
# package org.allbinary.graphics.font

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Graphics; module Font

class MyFontProcessor
    

    def self.defaultCharWidth(font)
        return font.charWidth("C")
    end
    

    def self.defaultStringWidth(font, size)
        return ((((MyFontProcessor.defaultCharWidth(font) * size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_graphics_font_MyFontProcessor_instance
    end
    

    def process(graphics)
    end

    def self.instance()
        MyFontProcessor.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_graphics_font_MyFontProcessor_instance) ? @@jfields_org_allbinary_graphics_font_MyFontProcessor_instance : nil
    end

    def self.instance=(value)
        MyFontProcessor.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_graphics_font_MyFontProcessor_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_graphics_font_MyFontProcessor_instance = MyFontProcessor.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            MyFontProcessor.java_static_fields
            return MyFontProcessor.const_get(name, false) if MyFontProcessor.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Font, "javax/microedition/lcdui/Font" unless const_defined?(:Font, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end

begin
    MyFontProcessor.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

