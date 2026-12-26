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
require "java/lang/JavaClass"
require "java/lang/JavaArithmetic"
require "org/allbinary/animation/RotationAnimation"

module ::Org; module Allbinary; module Animation; module Image

class LazyImageRotationAnimation < ::Org::Allbinary::Animation::RotationAnimation
    attr_accessor :logUtil, :layoutIndex, :instanceId, :animationInterfaceFactoryInterface, :NULL_INDEX_ANIMATION, :animation, :scaleProperties
class ActualRotationAnimation < ::Org::Allbinary::Animation::RotationAnimation
            attr_accessor :lazyImageRotationAnimation, :index

            def jfields_org_allbinary_animation_image_LazyImageRotationAnimation_ActualRotationAnimation
                @lazyImageRotationAnimation = nil unless instance_variable_defined?(:@lazyImageRotationAnimation)
                @index = 0 unless instance_variable_defined?(:@index)
            end
            

            def initialize(lazyImageRotationAnimation)
                super(::Org::Allbinary::MathPackage::AngleInfo.getInstance(::Org::Allbinary::MathPackage::AngleFactory.getInstance().QUARTER_TOTAL_ANGLE), ::Org::Allbinary::Util::CircularIndexUtil.createInstance(4), @java_captured_animationBehavior)
                jfields_org_allbinary_animation_image_LazyImageRotationAnimation_ActualRotationAnimation
                @lazyImageRotationAnimation = lazyImageRotationAnimation
            end
            

            def setFrame(index)
                @index = index
            end
            java_overload :setFrame, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
            

            def getFrame()
                return @index
            end
            java_overload :getFrame, 0
            

            def paintXY(graphics, x, y)
                begin
                    ::Org::Allbinary::Image::ImageCacheFactory.getInstance().insertFirst(self)
                    @lazyImageRotationAnimation.animation = @lazyImageRotationAnimation.NULL_INDEX_ANIMATION
                rescue StandardError => e
                    logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
                    logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.PROCESS, e)
                end
            end
            java_overload :paintXY, 3, -> { [::Javax::Microedition::Lcdui::Graphics, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) end
            

            def paintThreedXYZ(graphics, x, y, z)
                begin
                    ::Org::Allbinary::Image::ImageCacheFactory.getInstance().insertFirst(self)
                    @lazyImageRotationAnimation.animation = @lazyImageRotationAnimation.NULL_INDEX_ANIMATION
                rescue StandardError => e
                    logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
                    logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.PROCESS, e)
                end
            end
            java_overload :paintThreedXYZ, 4, -> { [::Javax::Microedition::Lcdui::Graphics, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) && java_overload_args[3].is_a?(::Integer) end
        end

    def jfields_org_allbinary_animation_image_LazyImageRotationAnimation
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @layoutIndex = 0 unless instance_variable_defined?(:@layoutIndex)
        @instanceId = 0 unless instance_variable_defined?(:@instanceId)
        @animationInterfaceFactoryInterface = nil unless instance_variable_defined?(:@animationInterfaceFactoryInterface)
        @NULL_INDEX_ANIMATION = nil unless instance_variable_defined?(:@NULL_INDEX_ANIMATION)
        @animation = nil unless instance_variable_defined?(:@animation)
        @scaleProperties = ::Org::Allbinary::Media::ScaleProperties.instance
    end
    

    def initialize(layoutIndex, instanceId, scaleProperties, animationInterfaceFactoryInterface, animationBehavior)
        super(::Org::Allbinary::MathPackage::AngleInfo.getInstance(::Org::Allbinary::MathPackage::AngleFactory.getInstance().QUARTER_TOTAL_ANGLE), ::Org::Allbinary::Util::CircularIndexUtil.createInstance(4), animationBehavior)
        jfields_org_allbinary_animation_image_LazyImageRotationAnimation
        @layoutIndex = layoutIndex
        @instanceId = instanceId
        @animationInterfaceFactoryInterface = animationInterfaceFactoryInterface
        imageCache = ::Org::Allbinary::Image::ImageCacheFactory.getInstance()
        imageCache.add(self)
        @scaleProperties = scaleProperties
        @NULL_INDEX_ANIMATION = ::Org::Allbinary::Animation::NullRotationAnimationFactory.getFactoryInstance().getInstance(0)
        # local class ActualRotationAnimation is defined in the class body
        @animation = ActualRotationAnimation.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.instance_variable_set(:@java_captured_animationBehavior, animationBehavior); java_inner.__send__(:initialize, self) }
    end
    

    def setRealAnimation()
        begin
            animation = @animation
            @animationInterfaceFactoryInterface.setInitialScale(@scaleProperties)
            @animation = @animationInterfaceFactoryInterface.getInstance(@instanceId)
            @animation.setState(animation)
        rescue StandardError => e
            @logUtil.put(@commonStrings.EXCEPTION, self, SET_REAL_ANIMATION, e)
        end
    end
    java_overload :setRealAnimation, 0
    

    def setScale(scaleX, scaleY)
        scaleX = scaleX.to_f
        scaleY = scaleY.to_f
        @animation.setScale(scaleX, scaleY)
    end
    java_overload :setScale, 2, -> { [nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Numeric) && java_overload_args[1].is_a?(::Numeric) end
    

    def getAnimationBehavior()
        return @animation.getAnimationBehavior()
    end
    java_overload :getAnimationBehavior, 0
    

    # throws Exception
    def set(gl)
        @animation.set(gl)
    end
    java_overload :set, 1, -> { [::Javax::Microedition::Khronos::Opengles::GL] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Khronos::Opengles::GL)) end
    

    def setAlpha(alpha)
        @animation.setAlpha(alpha)
    end
    java_overload :setAlpha, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def setDx(dx)
        @animation.setDx(dx)
    end
    java_overload :setDx, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def setDy(dy)
        @animation.setDy(dy)
    end
    java_overload :setDy, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def setMaxScale(maxScaleX, maxScaleY)
        maxScaleX = maxScaleX.to_f
        maxScaleY = maxScaleY.to_f
        @animation.setMaxScale(maxScaleX, maxScaleY)
    end
    java_overload :setMaxScale, 2, -> { [nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Numeric) && java_overload_args[1].is_a?(::Numeric) end
    

    def nextRotation()
        rotationAnimation = (@animation)
        rotationAnimation.nextRotation()
    end
    java_overload :nextRotation, 0
    

    def previousRotation()
        rotationAnimation = (@animation)
        rotationAnimation.previousRotation()
    end
    java_overload :previousRotation, 0
    

    def nextRotationX()
        rotationAnimation = (@animation)
        rotationAnimation.nextRotationX()
    end
    java_overload :nextRotationX, 0
    

    def previousRotationX()
        rotationAnimation = (@animation)
        rotationAnimation.previousRotationX()
    end
    java_overload :previousRotationX, 0
    

    def nextRotationZ()
        rotationAnimation = (@animation)
        rotationAnimation.nextRotationZ()
    end
    java_overload :nextRotationZ, 0
    

    def previousRotationZ()
        rotationAnimation = (@animation)
        rotationAnimation.previousRotationZ()
    end
    java_overload :previousRotationZ, 0
    

    def changeBasicColor(basicColor)
        @animation.changeBasicColor(basicColor)
    end
    java_overload :changeBasicColor, 1, -> { [::Org::Allbinary::Graphics::Color::BasicColor] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Graphics::Color::BasicColor)) end
    

    def getBasicColorP()
        return @animation.getBasicColorP()
    end
    java_overload :getBasicColorP, 0
    

    def getChangeBasicColor()
        return @animation.getChangeBasicColor()
    end
    java_overload :getChangeBasicColor, 0
    

    def getChangeColor()
        return @animation.getChangeColor()
    end
    java_overload :getChangeColor, 0
    

    def getColor()
        return @animation.getColor()
    end
    java_overload :getColor, 0
    

    def getDx()
        return @animation.getDx()
    end
    java_overload :getDx, 0
    

    def getDy()
        return @animation.getDy()
    end
    java_overload :getDy, 0
    

    def isThreed()
        return @animation.isThreed()
    end
    java_overload :isThreed, 0
    

    # throws Exception
    def nextFrame()
        @animation.nextFrame()
    end
    java_overload :nextFrame, 0
    

    def reset()
        @animation.reset()
    end
    java_overload :reset, 0
    

    def setFrame(index)
        @animation.setFrame(index)
    end
    java_overload :setFrame, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def getFrame()
        return @animation.getFrame()
    end
    java_overload :getFrame, 0
    

    # throws Exception
    def getAnimationSize()
        return @animation.getAnimationSize()
    end
    java_overload :getAnimationSize, 0
    

    def getSize()
        return @animation.getSize()
    end
    java_overload :getSize, 0
    

    def previousFrame()
        @animation.previousFrame()
    end
    java_overload :previousFrame, 0
    

    def isLastFrame()
        return @animation.isLastFrame()
    end
    java_overload :isLastFrame, 0
    

    def setSequence(sequence)
        @animation.setSequence(sequence)
    end
    java_overload :setSequence, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].instance_variable_get(:@java_component) || :I) == :I && (java_overload_args[0].empty? || java_overload_args[0][0].is_a?(::Integer)))) end
    

    def getSequence()
        return @animation.getSequence()
    end
    java_overload :getSequence, 0
    

    def getWidth()
        return @animation.getWidth()
    end
    java_overload :getWidth, 0
    

    def paintXY(graphics, x, y)
        begin
            @animation.paintXY(graphics, x, y)
        rescue StandardError => e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.PROCESS, e)
        end
    end
    java_overload :paintXY, 3, -> { [::Javax::Microedition::Lcdui::Graphics, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) end
    

    def paintThreedXYZ(graphics, x, y, z)
        begin
            @animation.paintThreedXYZ(graphics, x, y, z)
        rescue StandardError => e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.PROCESS, e)
        end
    end
    java_overload :paintThreedXYZ, 4, -> { [::Javax::Microedition::Lcdui::Graphics, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) && java_overload_args[3].is_a?(::Integer) end
    

    def toString()
        commonSeps = ::Org::Allbinary::StringPackage::CommonSeps.getInstance()
        image = @animationInterfaceFactoryInterface.getImage()
        return ::Org::Allbinary::Logic::StringPackage::StringMaker.new().append(super.to_s).append(commonSeps.SPACE).append(image.getName()).append(commonSeps.SPACE).appendint(((image.getWidth()).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })).append(commonSeps.SPACE).appendint(((image.getHeight()).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })).to_s
    end
    java_overload :toString, 0
    alias_method :to_s, :toString

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:SET_REAL_ANIMATION, "setRealAnimation")
        begin
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:SET_REAL_ANIMATION].include?(name)
            LazyImageRotationAnimation.java_static_fields
            return LazyImageRotationAnimation.const_get(name, false) if LazyImageRotationAnimation.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Khronos; module Opengles; autoload :GL, "javax/microedition/khronos/opengles/GL" unless const_defined?(:GL, false); end; end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :IndexedAnimation, "org/allbinary/animation/IndexedAnimation" unless const_defined?(:IndexedAnimation, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :NullRotationAnimationFactory, "org/allbinary/animation/NullRotationAnimationFactory" unless const_defined?(:NullRotationAnimationFactory, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Image; autoload :ImageCache, "org/allbinary/image/ImageCache" unless const_defined?(:ImageCache, false); end; end; end
module ::Org; module Allbinary; module Image; autoload :ImageCacheFactory, "org/allbinary/image/ImageCacheFactory" unless const_defined?(:ImageCacheFactory, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module MathPackage; autoload :AngleFactory, "org/allbinary/math/AngleFactory" unless const_defined?(:AngleFactory, false); end; end; end
module ::Org; module Allbinary; module MathPackage; autoload :AngleInfo, "org/allbinary/math/AngleInfo" unless const_defined?(:AngleInfo, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Media; autoload :ScaleProperties, "org/allbinary/media/ScaleProperties" unless const_defined?(:ScaleProperties, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :CircularIndexUtil, "org/allbinary/util/CircularIndexUtil" unless const_defined?(:CircularIndexUtil, false); end; end; end
autoload :BaseImageAnimationFactory, "org/allbinary/animation/image/BaseImageAnimationFactory" unless const_defined?(:BaseImageAnimationFactory, false)

begin
    LazyImageRotationAnimation.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

