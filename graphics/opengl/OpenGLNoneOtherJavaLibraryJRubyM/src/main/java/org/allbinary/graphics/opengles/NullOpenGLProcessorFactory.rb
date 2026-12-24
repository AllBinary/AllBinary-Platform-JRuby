# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.graphics.opengles

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Graphics; module Opengles

class NullOpenGLProcessorFactory
    

    def self.getInstance()
        return @@jfields_org_allbinary_graphics_opengles_NullOpenGLProcessorFactory_instance
    end

    def self.instance()
        NullOpenGLProcessorFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_graphics_opengles_NullOpenGLProcessorFactory_instance) ? @@jfields_org_allbinary_graphics_opengles_NullOpenGLProcessorFactory_instance : nil
    end

    def self.instance=(value)
        NullOpenGLProcessorFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_graphics_opengles_NullOpenGLProcessorFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_graphics_opengles_NullOpenGLProcessorFactory_instance = OpenGLProcessor.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            NullOpenGLProcessorFactory.java_static_fields
            return NullOpenGLProcessorFactory.const_get(name, false) if NullOpenGLProcessorFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :OpenGLProcessor, "org/allbinary/graphics/opengles/OpenGLProcessor" unless const_defined?(:OpenGLProcessor, false)

begin
    NullOpenGLProcessorFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

