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
require "org/allbinary/animation/image/ScaleBaseProcessor"

module ::Org; module Allbinary; module Animation; module Image

class ScaleProcessor < ScaleBaseProcessor
    attr_accessor :logUtil, :commonStrings, :imageScaleUtil

    def jfields_org_allbinary_animation_image_ScaleProcessor
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
        @imageScaleUtil = ::Org::Allbinary::Media::Image::ImageScaleUtil.getInstance()
    end

    def initialize
        super()
        jfields_org_allbinary_animation_image_ScaleProcessor
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_animation_image_ScaleProcessor_instanceC
    end
    

    def update(originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY)
        scaleX = scaleX.to_f
        scaleY = scaleY.to_f
        maxScaleX = maxScaleX.to_f
        maxScaleY = maxScaleY.to_f
        begin
            @imageScaleUtil.scale2(originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY)
        rescue StandardError => e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.UPDATE, e)
        end
    end
    java_overload :update, 8, -> { [::Javax::Microedition::Lcdui::Image, nil, nil, nil, nil, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Image)) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].empty? || !(java_overload_args[1][0].is_a?(::Numeric) || java_overload_args[1][0].is_a?(::String) || java_overload_args[1][0] == true || java_overload_args[1][0] == false)))) && (java_overload_args[2].nil? || (java_overload_args[2].is_a?(::Array) && (java_overload_args[2].empty? || !(java_overload_args[2][0].is_a?(::Numeric) || java_overload_args[2][0].is_a?(::String) || java_overload_args[2][0] == true || java_overload_args[2][0] == false)))) && java_overload_args[3].is_a?(::Integer) && java_overload_args[4].is_a?(::Numeric) && java_overload_args[5].is_a?(::Numeric) && java_overload_args[6].is_a?(::Numeric) && java_overload_args[7].is_a?(::Numeric) end

    def self.instanceC()
        ScaleProcessor.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_animation_image_ScaleProcessor_instanceC) ? @@jfields_org_allbinary_animation_image_ScaleProcessor_instanceC : nil
    end

    def self.instanceC=(value)
        ScaleProcessor.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_animation_image_ScaleProcessor_instanceC = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_animation_image_ScaleProcessor_instanceC = ScaleProcessor.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ScaleProcessor.java_static_fields
            return ScaleProcessor.const_get(name, false) if ScaleProcessor.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Media; module Image; autoload :ImageScaleUtil, "org/allbinary/media/image/ImageScaleUtil" unless const_defined?(:ImageScaleUtil, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end

begin
    ScaleProcessor.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

