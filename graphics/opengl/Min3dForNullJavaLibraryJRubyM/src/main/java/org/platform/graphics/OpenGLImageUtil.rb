# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.platform.graphics

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/image/opengles/OpenGLImageUtilBase"

module ::Org; module Platform; module Graphics

class OpenGLImageUtil < ::Org::Allbinary::Image::Opengles::OpenGLImageUtilBase
    

    def self.getInstance()
        return @@jfields_org_platform_graphics_OpenGLImageUtil_instance
    end

    def self.instance()
        OpenGLImageUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_platform_graphics_OpenGLImageUtil_instance) ? @@jfields_org_platform_graphics_OpenGLImageUtil_instance : nil
    end

    def self.instance=(value)
        OpenGLImageUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_platform_graphics_OpenGLImageUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_platform_graphics_OpenGLImageUtil_instance = OpenGLImageUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            OpenGLImageUtil.java_static_fields
            return OpenGLImageUtil.const_get(name, false) if OpenGLImageUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    OpenGLImageUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

