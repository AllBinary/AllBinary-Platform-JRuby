# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.graphics.opengles

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Graphics; module Opengles

class OpenGLThreadUtil
    

    def self.getInstance()
        return @@jfields_org_allbinary_graphics_opengles_OpenGLThreadUtil_instance
    end
    

    def set(glSurfaceView)
    end
    

    def onPause()
    end
    

    def onResume()
    end

    def self.instance()
        OpenGLThreadUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_graphics_opengles_OpenGLThreadUtil_instance) ? @@jfields_org_allbinary_graphics_opengles_OpenGLThreadUtil_instance : nil
    end

    def self.instance=(value)
        OpenGLThreadUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_graphics_opengles_OpenGLThreadUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_graphics_opengles_OpenGLThreadUtil_instance = OpenGLThreadUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            OpenGLThreadUtil.java_static_fields
            return OpenGLThreadUtil.const_get(name, false) if OpenGLThreadUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    OpenGLThreadUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

