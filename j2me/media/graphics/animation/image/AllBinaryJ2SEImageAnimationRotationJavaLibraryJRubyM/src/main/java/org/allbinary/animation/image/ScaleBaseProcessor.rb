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
# package org.allbinary.animation.image

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Animation; module Image

class ScaleBaseProcessor
    

    def self.getInstance()
        return @@jfields_org_allbinary_animation_image_ScaleBaseProcessor_instance
    end
    

    def update(originalImage, originalImageArray, imageToShowArray, index, scaleX, scaleY, maxScaleX, maxScaleY)
        scaleX = scaleX.to_f
        scaleY = scaleY.to_f
        maxScaleX = maxScaleX.to_f
        maxScaleY = maxScaleY.to_f
    end

    def self.instance()
        ScaleBaseProcessor.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_animation_image_ScaleBaseProcessor_instance) ? @@jfields_org_allbinary_animation_image_ScaleBaseProcessor_instance : nil
    end

    def self.instance=(value)
        ScaleBaseProcessor.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_animation_image_ScaleBaseProcessor_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_animation_image_ScaleBaseProcessor_instance = ScaleBaseProcessor.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ScaleBaseProcessor.java_static_fields
            return ScaleBaseProcessor.const_get(name, false) if ScaleBaseProcessor.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end

begin
    ScaleBaseProcessor.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

