# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.graphics.opengles.vbo

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/graphics/threed/min3d/renderer/processor/ObjectThreedOpenGLProcessor"

module ::Org; module Allbinary; module Graphics; module Opengles; module Vbo

class TextureAttributePointerVBOOpenGLProcessor < ::Org::Allbinary::Graphics::Threed::Min3d::Renderer::Processor::ObjectThreedOpenGLProcessor
    

    def self.getInstance()
        return @@jfields_org_allbinary_graphics_opengles_vbo_TextureAttributePointerVBOOpenGLProcessor_instance
    end
    

    def initialize()
        super()
    end
    

    def process(gl, anyType)
        raise RuntimeError.new()
    end
    java_overload :process, 2, -> { [::Javax::Microedition::Khronos::Opengles::GL10, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Khronos::Opengles::GL10)) end

    def self.instance()
        TextureAttributePointerVBOOpenGLProcessor.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_graphics_opengles_vbo_TextureAttributePointerVBOOpenGLProcessor_instance) ? @@jfields_org_allbinary_graphics_opengles_vbo_TextureAttributePointerVBOOpenGLProcessor_instance : nil
    end

    def self.instance=(value)
        TextureAttributePointerVBOOpenGLProcessor.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_graphics_opengles_vbo_TextureAttributePointerVBOOpenGLProcessor_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_graphics_opengles_vbo_TextureAttributePointerVBOOpenGLProcessor_instance = TextureAttributePointerVBOOpenGLProcessor.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            TextureAttributePointerVBOOpenGLProcessor.java_static_fields
            return TextureAttributePointerVBOOpenGLProcessor.const_get(name, false) if TextureAttributePointerVBOOpenGLProcessor.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Khronos; module Opengles; autoload :GL10, "javax/microedition/khronos/opengles/GL10" unless const_defined?(:GL10, false); end; end; end; end

begin
    TextureAttributePointerVBOOpenGLProcessor.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

