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

class OpenGLESImageProcessor
    

    def self.getInstance()
        return @@jfields_org_allbinary_image_opengles_OpenGLESImageProcessor_instance
    end
    

    def translate(gl, translateX, translateY)
        translateX = translateX.to_f
        translateY = translateY.to_f
        gl.glTranslatef(translateX, translateY, 0)
    end
    

    def rotate(gl, angle)
        angle = angle.to_f
        gl.glRotatef(-angle, 0, 0, 1)
    end
    

    def scale(gl, scaleX, scaleY)
        scaleX = scaleX.to_f
        scaleY = scaleY.to_f
        gl.glScalef(scaleX, scaleY, 1)
    end
    

    def colorMask(gl, red, green, blue, alpha)
        red = red.to_f
        green = green.to_f
        blue = blue.to_f
        alpha = alpha.to_f
    end

    def self.instance()
        OpenGLESImageProcessor.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_image_opengles_OpenGLESImageProcessor_instance) ? @@jfields_org_allbinary_image_opengles_OpenGLESImageProcessor_instance : nil
    end

    def self.instance=(value)
        OpenGLESImageProcessor.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_image_opengles_OpenGLESImageProcessor_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_image_opengles_OpenGLESImageProcessor_instance = OpenGLESImageProcessor.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            OpenGLESImageProcessor.java_static_fields
            return OpenGLESImageProcessor.const_get(name, false) if OpenGLESImageProcessor.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Khronos; module Opengles; autoload :GL10, "javax/microedition/khronos/opengles/GL10" unless const_defined?(:GL10, false); end; end; end; end

begin
    OpenGLESImageProcessor.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

