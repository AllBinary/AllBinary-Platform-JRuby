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
# package org.allbinary.animation.image

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/animation/image/ImageBaseRotationAnimation"

module ::Org; module Allbinary; module Animation; module Image

class AllBinaryHTMLImageRotationAnimation < ImageBaseRotationAnimation
    attr_accessor :imageRotationUtil, :imageModifierUtil, :originalImage, :twoImages, :canvasSurfaceArray, :imageToShow, :bufferedImageIndex, :alphaProcessor

    def jfields_org_allbinary_animation_image_AllBinaryHTMLImageRotationAnimation
        @imageRotationUtil = ::Org::Allbinary::Media::Image::ImageRotationUtil.getInstance()
        @imageModifierUtil = ::Org::Allbinary::Media::Image::ImageModifierUtil.getInstanceOrCreate()
        @originalImage = nil unless instance_variable_defined?(:@originalImage)
        @twoImages = Array.new(2, nil)
        @canvasSurfaceArray = Array.new(2, nil)
        @imageToShow = nil unless instance_variable_defined?(:@imageToShow)
        @bufferedImageIndex = 0 unless instance_variable_defined?(:@bufferedImageIndex)
        @alphaProcessor = AlphaBaseProcessor.getInstance()
    end
    

    def initialize(originalImage, image, angleInfo, totalAngle, animationBehavior)
        super(image, angleInfo, totalAngle, animationBehavior)
        jfields_org_allbinary_animation_image_AllBinaryHTMLImageRotationAnimation
        @originalImage = originalImage
        @imageToShow = image
        @twoImages[0] = image
        @twoImages[1] = ::Org::Allbinary::Media::Image::ImageCopyUtil.getInstance().createImage(image)
        @canvasSurfaceArray[0] = self.getCanvasSurface(@twoImages[0])
        @canvasSurfaceArray[1] = self.getCanvasSurface(@twoImages[1])
    end
    

    def getCanvasSurface(image)
        htmlImage = image
        canvasImage = htmlImage.getImage()
        playN = ::Playn::Core::PlayN.getInstance()
        htmlGraphics = playN.graphics()
        canvas = htmlGraphics.get(canvasImage)
        canvas.translate((@originalImage.getWidth()).java_div(2), (@originalImage.getHeight()).java_div(2))
        return canvas
    end
    java_overload :getCanvasSurface, 1, -> { [::Javax::Microedition::Lcdui::Image] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Image)) end
    

    def setBasicColorP(basicColor)
        changed = false
        if self.getBasicColorP() == nil || self.getBasicColorP().to_i != basicColor.to_i
            changed = true
        end
        AllBinaryHTMLImageRotationAnimation.superclass.java_super_method(:setBasicColorP, 1).bind(self).call(basicColor)
        if changed
            self.updateImage()
        end
    end
    java_overload :setBasicColorP, 1, -> { [::Org::Allbinary::Graphics::Color::BasicColor] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Graphics::Color::BasicColor)) end
    

    def setAlpha(alpha)
        changed = false
        if @alphaP != alpha
            changed = true
        end
        AllBinaryHTMLImageRotationAnimation.superclass.java_super_method(:setAlpha, 1).bind(self).call(alpha)
        if changed
            @alphaProcessor = AlphaProcessor.getInstance()
            self.updateImage()
        end
    end
    java_overload :setAlpha, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def nextRotation()
        AllBinaryHTMLImageRotationAnimation.superclass.java_super_method(:nextRotation, 0).bind(self).call()
        self.updateImage()
    end
    java_overload :nextRotation, 0
    

    def previousRotation()
        AllBinaryHTMLImageRotationAnimation.superclass.java_super_method(:previousRotation, 0).bind(self).call()
        self.updateImage()
    end
    java_overload :previousRotation, 0
    

    def updateImage()
        canvasSurface = @canvasSurfaceArray[@bufferedImageIndex]
        canvasSurface.save()
        @imageRotationUtil.rotateImageCanvasSurfaceClear(@originalImage, @twoImages[@bufferedImageIndex], canvasSurface, @angleInfo.getAngle() + 90)
        @alphaProcessor.setAlpha(@imageModifierUtil, @originalImage, @twoImages[@bufferedImageIndex], @alphaP)
        @imageRotationUtil.drawImage(@originalImage, @imageToShow, canvasSurface)
        canvasSurface.restore()
        self.swap()
    end
    java_overload :updateImage, 0
    

    def setFrame(index)
        AllBinaryHTMLImageRotationAnimation.superclass.java_super_method(:setFrame, 1).bind(self).call(index)
        self.updateImage()
    end
    java_overload :setFrame, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def swap()
        @imageToShow = @twoImages[@bufferedImageIndex]
        if @bufferedImageIndex == 0
            @bufferedImageIndex = 1
        else
            @bufferedImageIndex = 0
        end
    end
    java_overload :swap, 0
    

    def paintXY(graphics, x, y)
        graphics.drawImage(@imageToShow, x, y, @anchor)
    end
    java_overload :paintXY, 3, -> { [::Javax::Microedition::Lcdui::Graphics, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false); end; end; end
module ::Org; module Allbinary; module MathPackage; autoload :AngleInfo, "org/allbinary/math/AngleInfo" unless const_defined?(:AngleInfo, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Image; autoload :ImageCopyUtil, "org/allbinary/media/image/ImageCopyUtil" unless const_defined?(:ImageCopyUtil, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Image; autoload :ImageModifierUtil, "org/allbinary/media/image/ImageModifierUtil" unless const_defined?(:ImageModifierUtil, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Image; autoload :ImageRotationUtil, "org/allbinary/media/image/ImageRotationUtil" unless const_defined?(:ImageRotationUtil, false); end; end; end; end
module ::Org; module Microemu; module Device; module Playn; autoload :PlaynMutableImage, "org/microemu/device/playn/PlaynMutableImage" unless const_defined?(:PlaynMutableImage, false); end; end; end; end
module ::Playn; module Core; autoload :CoreCanvas, "playn/core/CoreCanvas" unless const_defined?(:CoreCanvas, false); end; end
module ::Playn; module Core; autoload :ImageImpl, "playn/core/ImageImpl" unless const_defined?(:ImageImpl, false); end; end
module ::Playn; module Core; autoload :PlayN, "playn/core/PlayN" unless const_defined?(:PlayN, false); end; end
module ::Playn; module Html; autoload :HtmlGraphics, "playn/html/HtmlGraphics" unless const_defined?(:HtmlGraphics, false); end; end
module ::Playn; module Html; autoload :HtmlImage, "playn/html/HtmlImage" unless const_defined?(:HtmlImage, false); end; end
autoload :AlphaBaseProcessor, "org/allbinary/animation/image/AlphaBaseProcessor" unless const_defined?(:AlphaBaseProcessor, false)
autoload :AlphaProcessor, "org/allbinary/animation/image/AlphaProcessor" unless const_defined?(:AlphaProcessor, false)

end; end; end; end

