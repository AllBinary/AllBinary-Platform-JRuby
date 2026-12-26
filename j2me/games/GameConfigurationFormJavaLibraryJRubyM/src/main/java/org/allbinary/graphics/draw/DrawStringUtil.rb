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
# package org.allbinary.graphics.draw

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Graphics; module Draw

class DrawStringUtil
    attr_accessor :EMPTY_STRING, :anchor

    def jfields_org_allbinary_graphics_draw_DrawStringUtil
        @EMPTY_STRING = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING
        @anchor = ::Org::Allbinary::Graphics::Anchor::TOP_LEFT
    end

    def initialize
        jfields_org_allbinary_graphics_draw_DrawStringUtil
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_graphics_draw_DrawStringUtil_instance
    end
    

    def drawCenterString(graphics, string, offset, length, x, y)
        width = (graphics.getFont().substringWidth(string, offset, length) >> 1)
        begin
            graphics.drawSubstring(string, offset, length, ((((x - width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), y, @anchor)
        rescue StandardError => e
            ::Org::Allbinary::Logic::Communication::Log::PreLogUtil.put(::Org::Allbinary::Logic::StringPackage::StringMaker.new().append("Exception: stringLength: ").appendint(string.length).append(" offset: ").appendint(offset).append(" currentLength: ").appendint(length).to_s, self, "drawCenterString")
        end
    end
    

    def drawCenterStrings(graphics, stringArray, maxWidth, charHeight, x, y)
        extraLines = 0
        index = 0
        while index < stringArray.length
            string = stringArray[index]
            if string != @EMPTY_STRING
                width = graphics.getFont().stringWidth(string)
                minTotalLines = 1
                if width > maxWidth
                    minTotalLines = ((((((width).java_idiv(maxWidth)) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
                linePortion = (string.length).java_idiv(minTotalLines)
                offset = 0
                currentLength = linePortion
                size = string.length
                while offset < size
                    if ((((offset + currentLength) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) > size
                        currentLength = ((((size - offset) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    end
                    if ((((offset + currentLength) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) != size
                        while currentLength > 0 && stringArray[index].charAt(((((offset + currentLength) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) != " "
                            currentLength = ((((currentLength - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        end
                        if currentLength <= 4
                            currentLength = linePortion
                        end
                    end
                    self.drawCenterString(graphics, string, offset, currentLength, x, ((((y + ((index + (jp = extraLines; extraLines = ((((extraLines + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)) * charHeight)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    offset = ((((offset + currentLength) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    currentLength = linePortion
                end
                extraLines = ((((extraLines - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            index += 1
        end
    end

    def self.instance()
        DrawStringUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_graphics_draw_DrawStringUtil_instance) ? @@jfields_org_allbinary_graphics_draw_DrawStringUtil_instance : nil
    end

    def self.instance=(value)
        DrawStringUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_graphics_draw_DrawStringUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_graphics_draw_DrawStringUtil_instance = DrawStringUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            DrawStringUtil.java_static_fields
            return DrawStringUtil.const_get(name, false) if DrawStringUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Font, "javax/microedition/lcdui/Font" unless const_defined?(:Font, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Graphics; autoload :Anchor, "org/allbinary/graphics/Anchor" unless const_defined?(:Anchor, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Opengles; autoload :OpenGLFeatureUtil, "org/allbinary/graphics/opengles/OpenGLFeatureUtil" unless const_defined?(:OpenGLFeatureUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :PreLogUtil, "org/allbinary/logic/communication/log/PreLogUtil" unless const_defined?(:PreLogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end

begin
    DrawStringUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

