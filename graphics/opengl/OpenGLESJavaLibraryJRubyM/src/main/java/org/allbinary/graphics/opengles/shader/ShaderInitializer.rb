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
# package org.allbinary.graphics.opengles.shader

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Graphics; module Opengles; module Shader

class ShaderInitializer
    attr_accessor :commonStrings

    def jfields_org_allbinary_graphics_opengles_shader_ShaderInitializer
        @commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
    end

    def initialize
        jfields_org_allbinary_graphics_opengles_shader_ShaderInitializer
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_graphics_opengles_shader_ShaderInitializer_instance
    end
    

    def init(gl, shader, attributeArray)
        return -1
    end

    def self.instance()
        ShaderInitializer.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_graphics_opengles_shader_ShaderInitializer_instance) ? @@jfields_org_allbinary_graphics_opengles_shader_ShaderInitializer_instance : nil
    end

    def self.instance=(value)
        ShaderInitializer.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_graphics_opengles_shader_ShaderInitializer_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_graphics_opengles_shader_ShaderInitializer_instance = ShaderInitializer.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ShaderInitializer.java_static_fields
            return ShaderInitializer.const_get(name, false) if ShaderInitializer.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Khronos; module Opengles; autoload :GL10, "javax/microedition/khronos/opengles/GL10" unless const_defined?(:GL10, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
autoload :Shader, "org/allbinary/graphics/opengles/shader/Shader" unless const_defined?(:Shader, false)

begin
    ShaderInitializer.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

