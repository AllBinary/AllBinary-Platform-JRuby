# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.animation

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/animation/IndexedAnimation"

module ::Org; module Allbinary; module Animation

class FillAnimation < IndexedAnimation
    attr_accessor :pixelBuffer, :width, :height

    def jfields_org_allbinary_animation_FillAnimation
        @pixelBuffer = nil unless instance_variable_defined?(:@pixelBuffer)
        @width = 0 unless instance_variable_defined?(:@width)
        @height = 0 unless instance_variable_defined?(:@height)
    end
    

    def initialize(pixelBuffer, width, height, animationBehavior)
        super(animationBehavior)
        jfields_org_allbinary_animation_FillAnimation
        @width = 100
        @height = 100
        @pixelBuffer = pixelBuffer
    end
    

    def setBasicColorP(basicColor)
        changed = false
        if self.getBasicColorP() == nil || self.getBasicColorP().to_i != basicColor.to_i
            changed = true
        end
        FillAnimation.superclass.java_super_method(:setBasicColorP, 1).bind(self).call(basicColor)
        if changed
            self.updateModifiers()
        end
    end
    java_overload :setBasicColorP, 1, -> { [::Org::Allbinary::Graphics::Color::BasicColor] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Graphics::Color::BasicColor)) end
    

    def changeBasicColor(basicColor)
        changed = false
        if self.getChangeBasicColor() == nil || self.getChangeBasicColor().to_i != basicColor.to_i
            changed = true
        end
        FillAnimation.superclass.java_super_method(:changeBasicColor, 1).bind(self).call(basicColor)
        if changed
            self.updateModifiers()
        end
    end
    java_overload :changeBasicColor, 1, -> { [::Org::Allbinary::Graphics::Color::BasicColor] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Graphics::Color::BasicColor)) end
    

    def setAlpha(alpha)
        changed = false
        if @alphaP != alpha
            changed = true
        end
        FillAnimation.superclass.java_super_method(:setAlpha, 1).bind(self).call(alpha)
        if changed
            self.updateModifiers()
        end
    end
    java_overload :setAlpha, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def setScale(scaleX, scaleY)
        scaleX = scaleX.to_f
        scaleY = scaleY.to_f
    end
    java_overload :setScale, 2, -> { [nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Numeric) && java_overload_args[1].is_a?(::Numeric) end
    

    def setMaxScale(maxScaleX, maxScaleY)
        maxScaleX = maxScaleX.to_f
        maxScaleY = maxScaleY.to_f
    end
    java_overload :setMaxScale, 2, -> { [nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Numeric) && java_overload_args[1].is_a?(::Numeric) end
    

    def updateModifiers()
    end
    java_overload :updateModifiers, 0
    

    def paint(g)
        g.drawRGB(@pixelBuffer, 0, @width, 0, 0, @width, @height, true)
    end
    java_overload :paint, 1, -> { [::Javax::Microedition::Lcdui::Graphics] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false)

end; end; end

