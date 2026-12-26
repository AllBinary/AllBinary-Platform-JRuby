# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.graphics.opengles

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Graphics; module Opengles

class OpenGLUtil
    

    def self.getInstance()
        return @@jfields_org_allbinary_graphics_opengles_OpenGLUtil_instance
    end
    

    def addImage(image)
        return image
    end
    

    def clear()
    end
    

    def addRunnable(runnable)
    end

    def self.instance()
        OpenGLUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_graphics_opengles_OpenGLUtil_instance) ? @@jfields_org_allbinary_graphics_opengles_OpenGLUtil_instance : nil
    end

    def self.instance=(value)
        OpenGLUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_graphics_opengles_OpenGLUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_graphics_opengles_OpenGLUtil_instance = OpenGLUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            OpenGLUtil.java_static_fields
            return OpenGLUtil.const_get(name, false) if OpenGLUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
require "java/lang/Runnable"

begin
    OpenGLUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

