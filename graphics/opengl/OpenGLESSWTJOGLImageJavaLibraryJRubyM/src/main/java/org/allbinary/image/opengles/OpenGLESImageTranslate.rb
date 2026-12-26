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
# package org.allbinary.image.opengles

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Image; module Opengles

class OpenGLESImageTranslate
    

    def self.getInstance()
        return @@jfields_org_allbinary_image_opengles_OpenGLESImageTranslate_instance
    end
    

    def translate(gl, openGLESImage, x, y)
        x = x.to_f
        y = y.to_f
        openGLESImage.imageProcessor.translate(gl, x, y)
    end
    

    def translate2(gl, openGLESImage)
    end

    def self.instance()
        OpenGLESImageTranslate.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_image_opengles_OpenGLESImageTranslate_instance) ? @@jfields_org_allbinary_image_opengles_OpenGLESImageTranslate_instance : nil
    end

    def self.instance=(value)
        OpenGLESImageTranslate.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_image_opengles_OpenGLESImageTranslate_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_image_opengles_OpenGLESImageTranslate_instance = OpenGLESImageTranslate.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            OpenGLESImageTranslate.java_static_fields
            return OpenGLESImageTranslate.const_get(name, false) if OpenGLESImageTranslate.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Khronos; module Opengles; autoload :GL10, "javax/microedition/khronos/opengles/GL10" unless const_defined?(:GL10, false); end; end; end; end
autoload :OpenGLESImage, "org/allbinary/image/opengles/OpenGLESImage" unless const_defined?(:OpenGLESImage, false)

begin
    OpenGLESImageTranslate.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

