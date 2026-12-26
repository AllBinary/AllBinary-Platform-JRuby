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

class AlphaBaseProcessor
    

    def self.getInstance()
        return @@jfields_org_allbinary_animation_image_AlphaBaseProcessor_instance
    end
    

    def setAlpha(imageModifierUtil, originalImage, imageToShow, alpha)
    end

    def self.instance()
        AlphaBaseProcessor.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_animation_image_AlphaBaseProcessor_instance) ? @@jfields_org_allbinary_animation_image_AlphaBaseProcessor_instance : nil
    end

    def self.instance=(value)
        AlphaBaseProcessor.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_animation_image_AlphaBaseProcessor_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_animation_image_AlphaBaseProcessor_instance = AlphaBaseProcessor.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            AlphaBaseProcessor.java_static_fields
            return AlphaBaseProcessor.const_get(name, false) if AlphaBaseProcessor.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Org; module Allbinary; module Media; module Image; autoload :ImageModifierUtil, "org/allbinary/media/image/ImageModifierUtil" unless const_defined?(:ImageModifierUtil, false); end; end; end; end

begin
    AlphaBaseProcessor.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

