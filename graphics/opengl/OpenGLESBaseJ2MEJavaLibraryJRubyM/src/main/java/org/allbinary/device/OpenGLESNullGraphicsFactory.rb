# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.device

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Device

class OpenGLESNullGraphicsFactory
    

    def self.getInstance()
        return @@jfields_org_allbinary_device_OpenGLESNullGraphicsFactory_instance
    end

    def self.instance()
        OpenGLESNullGraphicsFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_device_OpenGLESNullGraphicsFactory_instance) ? @@jfields_org_allbinary_device_OpenGLESNullGraphicsFactory_instance : nil
    end

    def self.instance=(value)
        OpenGLESNullGraphicsFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_device_OpenGLESNullGraphicsFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_device_OpenGLESNullGraphicsFactory_instance = OpenGLESGraphics.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            OpenGLESNullGraphicsFactory.java_static_fields
            return OpenGLESNullGraphicsFactory.const_get(name, false) if OpenGLESNullGraphicsFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :OpenGLESGraphics, "org/allbinary/device/OpenGLESGraphics" unless const_defined?(:OpenGLESGraphics, false)

begin
    OpenGLESNullGraphicsFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

