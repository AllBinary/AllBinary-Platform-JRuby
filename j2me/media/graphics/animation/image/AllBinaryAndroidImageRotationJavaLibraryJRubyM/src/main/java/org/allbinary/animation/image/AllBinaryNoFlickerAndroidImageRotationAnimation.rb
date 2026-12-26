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

class AllBinaryNoFlickerAndroidImageRotationAnimation < ImageBaseRotationAnimation
    attr_accessor :imageModifierUtil, :androidImageUtil, :matrix, :halfWidth, :halfHeight, :increment, :originalImage, :twoImages, :imageToShow, :bufferedImageIndex

    def jfields_org_allbinary_animation_image_AllBinaryNoFlickerAndroidImageRotationAnimation
        @imageModifierUtil = ::Org::Allbinary::Media::Image::ImageModifierUtil.getInstanceOrCreate()
        @androidImageUtil = ::Org::Allbinary::Media::Image::AndroidImageUtil.getInstance()
        @matrix = ::Android::Graphics::Matrix.new()
        @halfWidth = 0 unless instance_variable_defined?(:@halfWidth)
        @halfHeight = 0 unless instance_variable_defined?(:@halfHeight)
        @increment = 0 unless instance_variable_defined?(:@increment)
        @originalImage = nil unless instance_variable_defined?(:@originalImage)
        @twoImages = Array.new(2, nil)
        @imageToShow = nil unless instance_variable_defined?(:@imageToShow)
        @bufferedImageIndex = 0 unless instance_variable_defined?(:@bufferedImageIndex)
    end
    

    def initialize(originalImage, image, angleInfo, totalAngle, animationBehavior)
        super(image, angleInfo, totalAngle, animationBehavior)
        jfields_org_allbinary_animation_image_AllBinaryNoFlickerAndroidImageRotationAnimation
        @originalImage = originalImage
        @halfWidth = (image.getWidth() >> 1)
        @halfHeight = (image.getHeight() >> 1)
        @increment = (((((@angleInfo.getAngleIncrementInfo().getAngleIncrement())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }) + 32768) % 65536 - 32768)
        @imageToShow = image
        @twoImages[0] = image
        @twoImages[1] = ::Org::Allbinary::Media::Image::ImageCopyUtil.getInstance().createImage(image)
    end
    

    def setBasicColorP(basicColor)
        changed = false
        if self.getBasicColorP() == nil || self.getBasicColorP().to_i != basicColor.to_i
            @imageModifierUtil.setColor(@originalImage, @imageToShow, 0, basicColor)
            changed = true
        end
        AllBinaryNoFlickerAndroidImageRotationAnimation.superclass.java_super_method(:setBasicColorP, 1).bind(self).call(basicColor)
        if changed
            @matrix.setRotate(0.0, (@halfWidth).to_f, (@halfHeight).to_f)
            self.updateImage()
        end
    end
    java_overload :setBasicColorP, 1, -> { [::Org::Allbinary::Graphics::Color::BasicColor] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Graphics::Color::BasicColor)) end
    

    def changeBasicColor(basicColor)
        self.setBasicColorP(basicColor)
    end
    java_overload :changeBasicColor, 1, -> { [::Org::Allbinary::Graphics::Color::BasicColor] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Graphics::Color::BasicColor)) end
    

    def setAlpha(alpha)
        changed = false
        if @alphaP != alpha
            changed = true
        end
        AllBinaryNoFlickerAndroidImageRotationAnimation.superclass.java_super_method(:setAlpha, 1).bind(self).call(alpha)
        @imageModifierUtil.setAlpha(@originalImage, @imageToShow, 0, @alphaP)
        if changed
            @matrix.setRotate(0.0, (@halfWidth).to_f, (@halfHeight).to_f)
            self.updateImage()
        end
    end
    java_overload :setAlpha, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def nextRotation()
        AllBinaryNoFlickerAndroidImageRotationAnimation.superclass.java_super_method(:nextRotation, 0).bind(self).call()
        @matrix.setRotate((@increment).to_f, (@halfWidth).to_f, (@halfHeight).to_f)
        self.updateImage()
    end
    java_overload :nextRotation, 0
    

    def previousRotation()
        AllBinaryNoFlickerAndroidImageRotationAnimation.superclass.java_super_method(:previousRotation, 0).bind(self).call()
        @matrix.setRotate((-@increment).to_f, (@halfWidth).to_f, (@halfHeight).to_f)
        self.updateImage()
    end
    java_overload :previousRotation, 0
    

    def updateImage()
        @androidImageUtil.rotate(@twoImages[@bufferedImageIndex], @originalImage, @matrix, @imageModifierUtil.paint)
        self.swap()
    end
    java_overload :updateImage, 0
    

    def setFrame(index)
        currentFrame = @circularIndexUtil.getIndex()
        @circularIndexUtil.setIndex(index)
        newFrame = @circularIndexUtil.getIndex()
        @angleInfo.adjustAngle(newFrame)
        @matrix.setRotate(((((((newFrame - currentFrame) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f * (@increment).to_f, (@halfWidth).to_f, (@halfHeight).to_f)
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

module ::Android; module Graphics; autoload :Matrix, "android/graphics/Matrix" unless const_defined?(:Matrix, false); end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Allbinary; module MathPackage; autoload :AngleInfo, "org/allbinary/math/AngleInfo" unless const_defined?(:AngleInfo, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Image; autoload :AndroidImageUtil, "org/allbinary/media/image/AndroidImageUtil" unless const_defined?(:AndroidImageUtil, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Image; autoload :ImageCopyUtil, "org/allbinary/media/image/ImageCopyUtil" unless const_defined?(:ImageCopyUtil, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Image; autoload :ImageModifierUtil, "org/allbinary/media/image/ImageModifierUtil" unless const_defined?(:ImageModifierUtil, false); end; end; end; end

end; end; end; end

