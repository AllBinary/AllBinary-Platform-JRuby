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
require "org/allbinary/animation/image/ModifierBaseProcessor"

module ::Org; module Allbinary; module Animation; module Image

class AlphaProcessor < ModifierBaseProcessor
    

    def self.getInstance()
        return @@jfields_org_allbinary_animation_image_AlphaProcessor_instanceC
    end
    

    def updateAlpha(imageModifierUtil, originalImage, imageToShow, index, alpha)
        imageModifierUtil.setAlpha(originalImage, imageToShow, index, alpha)
    end
    java_overload :updateAlpha, 5, -> { [::Org::Allbinary::Media::Image::ImageModifierUtil, ::Javax::Microedition::Lcdui::Image, ::Javax::Microedition::Lcdui::Image, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Media::Image::ImageModifierUtil)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Javax::Microedition::Lcdui::Image)) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(::Javax::Microedition::Lcdui::Image)) && java_overload_args[3].is_a?(::Integer) && java_overload_args[4].is_a?(::Integer) end

    def self.instanceC()
        AlphaProcessor.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_animation_image_AlphaProcessor_instanceC) ? @@jfields_org_allbinary_animation_image_AlphaProcessor_instanceC : nil
    end

    def self.instanceC=(value)
        AlphaProcessor.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_animation_image_AlphaProcessor_instanceC = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_animation_image_AlphaProcessor_instanceC = AlphaProcessor.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            AlphaProcessor.java_static_fields
            return AlphaProcessor.const_get(name, false) if AlphaProcessor.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Org; module Allbinary; module Media; module Image; autoload :ImageModifierUtil, "org/allbinary/media/image/ImageModifierUtil" unless const_defined?(:ImageModifierUtil, false); end; end; end; end

begin
    AlphaProcessor.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

