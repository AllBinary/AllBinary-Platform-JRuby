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

class ResizableListenerHandler
    

    def self.getInstance()
        return @@jfields_org_allbinary_graphics_ResizableListenerHandler_instance
    end
    

    def setListener(resizableListenerInterface)
    end
    

    def fire(isFullScreen)
    end
    

    # throws Exception
    def fireEvent(value)
        java_monitor.synchronize do
        end
    end

    def self.instance()
        ResizableListenerHandler.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_graphics_ResizableListenerHandler_instance) ? @@jfields_org_allbinary_graphics_ResizableListenerHandler_instance : nil
    end

    def self.instance=(value)
        ResizableListenerHandler.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_graphics_ResizableListenerHandler_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_graphics_ResizableListenerHandler_instance = ResizableListenerHandler.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ResizableListenerHandler.java_static_fields
            return ResizableListenerHandler.const_get(name, false) if ResizableListenerHandler.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :ResizableListenerInterface, "org/allbinary/graphics/ResizableListenerInterface" unless const_defined?(:ResizableListenerInterface, false)

begin
    ResizableListenerHandler.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

