# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.image.opengles

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Image; module Opengles

class OpenGLESImageDraw
    

    def self.getInstance()
        return @@jfields_org_allbinary_image_opengles_OpenGLESImageDraw_instance
    end
    

    def drawRegion(gl, viewHeight, x_src, y_src, width, height, x, y, z)
        x_src = x_src.to_f
        y_src = y_src.to_f
        width = width.to_f
        height = height.to_f
    end
    

    def draw(gl, x, y, z)
    end

    def self.instance()
        OpenGLESImageDraw.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_image_opengles_OpenGLESImageDraw_instance) ? @@jfields_org_allbinary_image_opengles_OpenGLESImageDraw_instance : nil
    end

    def self.instance=(value)
        OpenGLESImageDraw.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_image_opengles_OpenGLESImageDraw_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_image_opengles_OpenGLESImageDraw_instance = OpenGLESImageDraw.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            OpenGLESImageDraw.java_static_fields
            return OpenGLESImageDraw.const_get(name, false) if OpenGLESImageDraw.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Khronos; module Opengles; autoload :GL10, "javax/microedition/khronos/opengles/GL10" unless const_defined?(:GL10, false); end; end; end; end

begin
    OpenGLESImageDraw.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

