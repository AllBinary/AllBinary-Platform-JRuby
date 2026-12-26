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
# package org.allbinary.media.image

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaClass"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Media; module Image

class ImageModifierUtil
    attr_accessor :logUtil, :commonStrings, :resourceCallbackStrings, :alphaArray

    def jfields_org_allbinary_media_image_ImageModifierUtil
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
        @resourceCallbackStrings = ::Org::Microemu::Device::ResourceCallbackStrings.getInstance()
        @alphaArray = nil unless instance_variable_defined?(:@alphaArray)
    end

    def initialize
        jfields_org_allbinary_media_image_ImageModifierUtil
    end
    

    def self.getInstanceOrCreate()
        return ImageModifierUtil.new()
    end
    

    def setColor(unusedOriginalImage, image, imageIndex, basicColor)
    end
    

    def changeColor(unusedOriginalImage, image, imageIndex, basicColor)
    end
    

    def setAlpha(originalImage, image, imageIndex, alpha)
        alphaF = (alpha).to_f
        alphaFloat = alphaF / 255.0
        self.setAlphaF(originalImage, image, imageIndex, alphaFloat)
    end
    

    def setAlphaF(originalImage, image, imageIndex, alpha)
        alpha = alpha.to_f
        if @alphaArray[imageIndex]
            @alphaArray[imageIndex] = false
            self.setAlpha2(originalImage, image, imageIndex, alpha)
        end
    end
    

    def setAlpha2(originalImage, image, imageIndex, alpha)
        alpha = alpha.to_f
        htmlImage = image
        canvasImage = htmlImage.getImage()
        originalPlaynImage = (originalImage).getImage()
        canvas = canvasImage.canvas()
        canvas.clear()
        canvas.setAlpha(alpha)
        canvas.drawImage(originalPlaynImage, 0, 0)
    end
    

    def setAlpha3(image, alpha)
        alpha = alpha.to_f
        alphaF = alpha
        alphaFloat = alphaF / 255.0
        htmlImage = image
        canvasImage = htmlImage.getImage()
        canvas = canvasImage.canvas()
        canvas.setAlpha(alphaFloat)
    end
    

    def getImageArray(originalImageArray)
        size = originalImageArray.length
        @alphaArray = (Array.new(size, false)).tap { |java_array| java_array.instance_variable_set(:@java_component, :Z) }
        imageArray = Array.new(size, nil)
        index = 0
        while index < size
            imageArray[index] = originalImageArray[index]
            self.handleImage(imageArray, index, originalImageArray[index])
            index += 1
        end
        return imageArray
    end
    

    def handleImage(imageArray, index, image)
        image3 = (image).getImage()
        if image3 != nil
            if image3.isReady() || image3.width() + image3.height() <= 0 || image.getName() == @resourceCallbackStrings.FROM_DATA
                self.copy(imageArray, index, image, image3)
            else
                callback = ->(java_outer_self) { Class.new(::Playn::Core::Util::Callback.is_a?(Class) ? ::Playn::Core::Util::Callback : Object) do
                    include(::Playn::Core::Util::Callback) unless ::Playn::Core::Util::Callback.is_a?(Class)
                    

                    define_method(:onSuccess) do |resource|
                        logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
                        logUtil.putF((java_outer_self.resourceCallbackStrings.DONE).java_text + (image.getName()).java_text, self, java_outer_self.resourceCallbackStrings.HANDLE_IMAGE)
                        (respond_to?(:copy, true) ? self : java_outer_self).copy(imageArray, index, image, image3)
                    end
                    java_overload :onSuccess, 1
                    

                    define_method(:onFailure) do |e|
                        logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
                        logUtil.putF(::Org::Allbinary::Logic::StringPackage::StringMaker.new().append(java_outer_self.commonStrings.EXCEPTION_LABEL).append(java_outer_self.resourceCallbackStrings.ERROR).append(image.getName()).to_s, self, java_outer_self.resourceCallbackStrings.HANDLE_IMAGE)
                    end
                    java_overload :onFailure, 1
                end.new() }.call(self)
                image3.addCallback(callback)
            end
        else
            @logUtil.putF((@resourceCallbackStrings.NULL).java_text + (image.isMutable()).java_text, self, @resourceCallbackStrings.HANDLE_IMAGE)
        end
    end
    

    def copy(imageArray, index, image, image3)
        begin
            image2 = ::Javax::Microedition::Lcdui::Image.createImageWH(image3.width(), image3.height())
            graphics = image2.getGraphics()
            graphics.drawImage(image, 0, 0, ::Org::Allbinary::Graphics::Anchor::TOP_LEFT)
            imageArray[index] = image2
        rescue StandardError => e
            @logUtil.putF((@commonStrings.EXCEPTION_LABEL).java_text + (@resourceCallbackStrings.DONE).java_text, self, @resourceCallbackStrings.HANDLE_IMAGE)
        end
    end
    

    def reset()
        size = @alphaArray.length
        index = 0
        while index < size
            @alphaArray[index] = true
            index += 1
        end
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Anchor, "org/allbinary/graphics/Anchor" unless const_defined?(:Anchor, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Microemu; module Device; module Playn; autoload :PlaynImage, "org/microemu/device/playn/PlaynImage" unless const_defined?(:PlaynImage, false); end; end; end; end
module ::Org; module Microemu; module Device; autoload :ResourceCallbackStrings, "org/microemu/device/ResourceCallbackStrings" unless const_defined?(:ResourceCallbackStrings, false); end; end; end
module ::Playn; module Core; autoload :CoreCanvas, "playn/core/CoreCanvas" unless const_defined?(:CoreCanvas, false); end; end
module ::Playn; module Core; autoload :CanvasImage, "playn/core/CanvasImage" unless const_defined?(:CanvasImage, false); end; end
module ::Playn; module Core; module Util; autoload :Callback, "playn/core/util/Callback" unless const_defined?(:Callback, false); end; end; end
module ::Playn; module Core; autoload :CoreImage, "playn/core/CoreImage" unless const_defined?(:CoreImage, false); end; end

end; end; end; end

