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
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/logic/util/event/handler/BasicEventHandler"

module ::Org; module Allbinary; module Graphics; module Color

class ColorChangeEventHandler < ::Org::Allbinary::Logic::Util::Event::Handler::BasicEventHandler
    

    def initialize()
        super()
    end
    

    def self.getInstance()
        java_monitor.synchronize do
        return @@jfields_org_allbinary_graphics_color_ColorChangeEventHandler_eventHandler
        end
    end

    def self.eventHandler()
        ColorChangeEventHandler.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_graphics_color_ColorChangeEventHandler_eventHandler) ? @@jfields_org_allbinary_graphics_color_ColorChangeEventHandler_eventHandler : nil
    end

    def self.eventHandler=(value)
        ColorChangeEventHandler.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_graphics_color_ColorChangeEventHandler_eventHandler = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_graphics_color_ColorChangeEventHandler_eventHandler = ColorChangeEventHandler.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ColorChangeEventHandler.java_static_fields
            return ColorChangeEventHandler.const_get(name, false) if ColorChangeEventHandler.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    ColorChangeEventHandler.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

