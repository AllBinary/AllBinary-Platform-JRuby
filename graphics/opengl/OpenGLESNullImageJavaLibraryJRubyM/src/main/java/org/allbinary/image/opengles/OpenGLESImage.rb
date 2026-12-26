#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
require "javax/microedition/lcdui/Image"
require "org/allbinary/image/opengles/OpenGLSurfaceChangedInterface"

module ::Org; module Allbinary; module Image; module Opengles

#OpenGLESNullImageJavaLibrary
class OpenGLESImage < ::Javax::Microedition::Lcdui::Image
    include OpenGLSurfaceChangedInterface
    attr_accessor :commonStrings, :textureFactory, :openGLBitmap, :openGLESImageProperties, :imageProcessor, :openGLESImageTranslate

    def jfields_org_allbinary_image_opengles_OpenGLESImage
        @commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
        @textureFactory = nil unless instance_variable_defined?(:@textureFactory)
        @openGLBitmap = nil unless instance_variable_defined?(:@openGLBitmap)
        @openGLESImageProperties = OpenGLESImageProperties.new()
        @imageProcessor = OpenGLESImageProcessor.getInstance()
        @openGLESImageTranslate = OpenGLESImageTranslate.getInstance()
    end
    

    def initialize(image, bitmapFactory, textureFactory)
        super()
        jfields_org_allbinary_image_opengles_OpenGLESImage
        @openGLBitmap = bitmapFactory.createBitmap(image)
        @textureFactory = textureFactory
    end
    

    # throws Exception
    def set(gl)
        raise StandardError.new(@commonStrings.NOT_IMPLEMENTED)
    end
    java_overload :set, 1, -> { [::Javax::Microedition::Khronos::Opengles::GL] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Khronos::Opengles::GL)) end
    

    def initTexture(gl)
        return false
    end
    java_overload :initTexture, 1, -> { [::Javax::Microedition::Khronos::Opengles::GL10] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Khronos::Opengles::GL10)) end
    

    def drawRegion(gl, viewHeight, x_src, y_src, width, height, x, y, z)
        x_src = x_src.to_f
        y_src = y_src.to_f
        width = width.to_f
        height = height.to_f
    end
    java_overload :drawRegion, 9, -> { [::Javax::Microedition::Khronos::Opengles::GL10, nil, nil, nil, nil, nil, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Khronos::Opengles::GL10)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Numeric) && java_overload_args[3].is_a?(::Numeric) && java_overload_args[4].is_a?(::Numeric) && java_overload_args[5].is_a?(::Numeric) && java_overload_args[6].is_a?(::Integer) && java_overload_args[7].is_a?(::Integer) && java_overload_args[8].is_a?(::Integer) end
    

    def draw(gl, x, y, z)
    end
    java_overload :draw, 4, -> { [::Javax::Microedition::Khronos::Opengles::GL10, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Khronos::Opengles::GL10)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) && java_overload_args[3].is_a?(::Integer) end
    

    def getType()
        return OpenGLESImage::TYPE
    end
    java_overload :getType, 0

    def self.texture2dList()
        OpenGLESImage.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_image_opengles_OpenGLESImage_texture2dList) ? @@jfields_org_allbinary_image_opengles_OpenGLESImage_texture2dList : nil
    end

    def self.texture2dList=(value)
        OpenGLESImage.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_image_opengles_OpenGLESImage_texture2dList = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:TYPE, 4)
        begin
            const_set(:NULL_OPENGL_IMAGE, OpenGLESImage.new(::Javax::Microedition::Lcdui::NullImage::NULL_IMAGE, ::Org::Allbinary::Platform::Graphics::PlatformBitmapBaseFactory::NULL_PLATFORM_BITMAP_BASE_FACTORY, ::Org::Allbinary::Platform::Opengles::PlatformTextureBaseFactory::NULL_PLATFORM_TEXTURE_BASE_FACTORY))
            @@jfields_org_allbinary_image_opengles_OpenGLESImage_texture2dList = ::Org::Allbinary::Util::BasicArrayListD.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NULL_OPENGL_IMAGE, :TYPE].include?(name)
            OpenGLESImage.java_static_fields
            return OpenGLESImage.const_get(name, false) if OpenGLESImage.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Khronos; module Opengles; autoload :GL, "javax/microedition/khronos/opengles/GL" unless const_defined?(:GL, false); end; end; end; end
module ::Javax; module Microedition; module Khronos; module Opengles; autoload :GL10, "javax/microedition/khronos/opengles/GL10" unless const_defined?(:GL10, false); end; end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :NullImage, "javax/microedition/lcdui/NullImage" unless const_defined?(:NullImage, false); end; end; end
module ::Org; module Allbinary; module Platform; module Graphics; autoload :PlatformBitmapBase, "org/allbinary/platform/graphics/PlatformBitmapBase" unless const_defined?(:PlatformBitmapBase, false); end; end; end; end
module ::Org; module Allbinary; module Platform; module Graphics; autoload :PlatformBitmapBaseFactory, "org/allbinary/platform/graphics/PlatformBitmapBaseFactory" unless const_defined?(:PlatformBitmapBaseFactory, false); end; end; end; end
module ::Org; module Allbinary; module Platform; module Opengles; autoload :PlatformTextureBaseFactory, "org/allbinary/platform/opengles/PlatformTextureBaseFactory" unless const_defined?(:PlatformTextureBaseFactory, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
autoload :OpenGLESImageProcessor, "org/allbinary/image/opengles/OpenGLESImageProcessor" unless const_defined?(:OpenGLESImageProcessor, false)
autoload :OpenGLESImageProperties, "org/allbinary/image/opengles/OpenGLESImageProperties" unless const_defined?(:OpenGLESImageProperties, false)
autoload :OpenGLESImageTranslate, "org/allbinary/image/opengles/OpenGLESImageTranslate" unless const_defined?(:OpenGLESImageTranslate, false)

begin
    OpenGLESImage.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

