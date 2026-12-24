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
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Graphics; module Opengles; module Shader

class LoadedShaderManager
    

    def self.getInstance()
        return @@jfields_org_allbinary_graphics_opengles_shader_LoadedShaderManager_instance
    end

    def self.instance()
        LoadedShaderManager.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_graphics_opengles_shader_LoadedShaderManager_instance) ? @@jfields_org_allbinary_graphics_opengles_shader_LoadedShaderManager_instance : nil
    end

    def self.instance=(value)
        LoadedShaderManager.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_graphics_opengles_shader_LoadedShaderManager_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_graphics_opengles_shader_LoadedShaderManager_instance = ShaderManager.new(-1, -1)
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            LoadedShaderManager.java_static_fields
            return LoadedShaderManager.const_get(name, false) if LoadedShaderManager.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :ShaderManager, "org/allbinary/graphics/opengles/shader/ShaderManager" unless const_defined?(:ShaderManager, false)

begin
    LoadedShaderManager.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

