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
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Graphics

class ScreenListenerHandler
    attr_accessor :screenListenerInterface

    def jfields_org_allbinary_graphics_ScreenListenerHandler
        @screenListenerInterface = ScreenEmptyListener.new()
    end

    def initialize
        jfields_org_allbinary_graphics_ScreenListenerHandler
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_graphics_ScreenListenerHandler_instance
    end
    

    def setListener(screenListenerInterface)
        @screenListenerInterface = screenListenerInterface
    end
    

    def fireWithState(isFullScreen)
        @screenListenerInterface.onFullScreen(isFullScreen)
    end
    

    def fire()
        @screenListenerInterface.onFullScreenDisplay()
    end

    def self.instance()
        ScreenListenerHandler.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_graphics_ScreenListenerHandler_instance) ? @@jfields_org_allbinary_graphics_ScreenListenerHandler_instance : nil
    end

    def self.instance=(value)
        ScreenListenerHandler.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_graphics_ScreenListenerHandler_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_graphics_ScreenListenerHandler_instance = ScreenListenerHandler.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ScreenListenerHandler.java_static_fields
            return ScreenListenerHandler.const_get(name, false) if ScreenListenerHandler.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :ScreenEmptyListener, "org/allbinary/graphics/ScreenEmptyListener" unless const_defined?(:ScreenEmptyListener, false)
autoload :ScreenListenerInterface, "org/allbinary/graphics/ScreenListenerInterface" unless const_defined?(:ScreenListenerInterface, false)

begin
    ScreenListenerHandler.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

