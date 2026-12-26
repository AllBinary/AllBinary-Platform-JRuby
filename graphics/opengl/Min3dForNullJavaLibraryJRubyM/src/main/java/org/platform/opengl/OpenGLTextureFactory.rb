# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.platform.opengl

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/platform/opengles/PlatformTextureBaseFactory"

module ::Org; module Platform; module Opengl

class OpenGLTextureFactory < ::Org::Allbinary::Platform::Opengles::PlatformTextureBaseFactory
    attr_accessor :gluUtils

    def jfields_org_platform_opengl_OpenGLTextureFactory
        @gluUtils = OpenGLGLUUtils.getInstance()
    end
    

    def self.getInstance()
        return @@jfields_org_platform_opengl_OpenGLTextureFactory_instance
    end
    

    def initialize()
        super()
        jfields_org_platform_opengl_OpenGLTextureFactory
    end
    

    def load(gl, target, level, image, border, flip)
        raise RuntimeError.new()
    end
    java_overload :load, 6, -> { [::Javax::Microedition::Khronos::Opengles::GL10, nil, nil, ::Javax::Microedition::Lcdui::Image, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Khronos::Opengles::GL10)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) && (java_overload_args[3].nil? || java_overload_args[3].is_a?(::Javax::Microedition::Lcdui::Image)) && java_overload_args[4].is_a?(::Integer) && (java_overload_args[5] == true || java_overload_args[5] == false) end

    def self.instance()
        OpenGLTextureFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_platform_opengl_OpenGLTextureFactory_instance) ? @@jfields_org_platform_opengl_OpenGLTextureFactory_instance : nil
    end

    def self.instance=(value)
        OpenGLTextureFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_platform_opengl_OpenGLTextureFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_platform_opengl_OpenGLTextureFactory_instance = OpenGLTextureFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            OpenGLTextureFactory.java_static_fields
            return OpenGLTextureFactory.const_get(name, false) if OpenGLTextureFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Khronos; module Opengles; autoload :GL10, "javax/microedition/khronos/opengles/GL10" unless const_defined?(:GL10, false); end; end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
autoload :OpenGLGLUUtils, "org/platform/opengl/OpenGLGLUUtils" unless const_defined?(:OpenGLGLUUtils, false)

begin
    OpenGLTextureFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

