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
# package org.allbinary.game.score

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaClass"
require "java/lang/JavaArithmetic"
require "org/allbinary/graphics/color/ColorChangeListener"
require "org/allbinary/graphics/font/UpdateMyFontInterface"
require "org/allbinary/graphics/paint/Paintable"

module ::Org; module Allbinary; module Game; module Score

class HighScoresPaintable < ::Org::Allbinary::Graphics::Paint::Paintable
    include ::Org::Allbinary::Graphics::Color::ColorChangeListener
    include ::Org::Allbinary::Graphics::Font::UpdateMyFontInterface
    attr_accessor :displayInfoSingleton, :myFontProcessor, :basicColor, :highScores, :anchor, :charHeight

    def jfields_org_allbinary_game_score_HighScoresPaintable
        @displayInfoSingleton = ::Org::Allbinary::Graphics::Displayable::DisplayInfoSingleton.getInstance()
        @myFontProcessor = ::Org::Allbinary::Graphics::Font::UpdateMyFontProcessor.new(self)
        @basicColor = ::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance().WHITE
        @highScores = NullHighScoresSingletonFactory.getInstance()
        @anchor = ::Org::Allbinary::Graphics::Anchor::TOP_LEFT
        @charHeight = 0 unless instance_variable_defined?(:@charHeight)
    end
    

    def initialize()
        super()
        jfields_org_allbinary_game_score_HighScoresPaintable
    end
    

    def updateMeasurement(graphics)
        font = graphics.getFont()
        @charHeight = font.getHeight()
        @myFontProcessor = ::Org::Allbinary::Graphics::Font::MyFontProcessor.getInstance()
    end
    java_overload :updateMeasurement, 1, -> { [::Javax::Microedition::Lcdui::Graphics] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) end
    

    def onEvent(eventObject)
        colorChangeEvent = eventObject
        @basicColor = colorChangeEvent.getBasicColorP()
    end
    java_overload :onEvent, 1, -> { [::Org::Allbinary::Logic::Util::Event::AllBinaryEventObject] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Logic::Util::Event::AllBinaryEventObject)) end
    

    def paint(graphics)
        @myFontProcessor.process(graphics)
        width = @displayInfoSingleton.getLastWidth()
        height = @displayInfoSingleton.getLastHeight()
        graphics.setColor(self.getBasicColorP().to_i)
        heading = @highScores.getHeading()
        topScoresWidth = (graphics.getFont().stringWidth(heading) >> 1)
        charHeight = @charHeight
        graphics.drawString(heading, ((((((width) >> ((1) & 31)) - topScoresWidth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), charHeight, @anchor)
        graphics.drawString(@highScores.getColumnOneHeading(), 10, ((((charHeight * 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @anchor)
        columnTwoHeading = @highScores.getColumnTwoHeading()
        columnTwoHeadingWidth = graphics.getFont().stringWidth(columnTwoHeading)
        graphics.drawString(columnTwoHeading, ((((width - 10 - columnTwoHeadingWidth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((charHeight * 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @anchor)
        index = 4
        largestSecondColumnWidth = columnTwoHeadingWidth
        list = @highScores.getList()
        size = list.size()
        vectorIndex = 0
        highScore = nil
        while vectorIndex < size && ((((charHeight * index) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < ((((height - (charHeight * 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            highScore = list.objectArray[vectorIndex]
            nextScoreWidth = graphics.getFont().stringWidth(highScore.getScoreString())
            if nextScoreWidth > largestSecondColumnWidth
                largestSecondColumnWidth = nextScoreWidth
            end
            vectorIndex = ((((vectorIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        vectorIndex = 0
        while vectorIndex < size && ((((charHeight * index) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < ((((height - (charHeight * 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            highScore = list.objectArray[vectorIndex]
            graphics.drawString(highScore.getName(), 10, ((((charHeight * index) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @anchor)
            graphics.drawString(highScore.getScoreString(), ((((width - 10 - largestSecondColumnWidth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((charHeight * index) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @anchor)
            index = ((((index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            vectorIndex = ((((vectorIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
    end
    java_overload :paint, 1, -> { [::Javax::Microedition::Lcdui::Graphics] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) end
    

    def setBasicColorP(basicColor)
        @basicColor = basicColor
    end
    java_overload :setBasicColorP, 1, -> { [::Org::Allbinary::Graphics::Color::BasicColor] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Graphics::Color::BasicColor)) end
    

    def getBasicColorP()
        return @basicColor
    end
    java_overload :getBasicColorP, 0
    

    def setHighScores(highScores)
        @highScores = highScores
    end
    java_overload :setHighScores, 1, -> { [HighScores] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(HighScores)) end
end

module ::Javax; module Microedition; module Lcdui; autoload :Font, "javax/microedition/lcdui/Font" unless const_defined?(:Font, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Anchor, "org/allbinary/graphics/Anchor" unless const_defined?(:Anchor, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorFactory, "org/allbinary/graphics/color/BasicColorFactory" unless const_defined?(:BasicColorFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :ColorChangeEvent, "org/allbinary/graphics/color/ColorChangeEvent" unless const_defined?(:ColorChangeEvent, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :DisplayInfoSingleton, "org/allbinary/graphics/displayable/DisplayInfoSingleton" unless const_defined?(:DisplayInfoSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Font; autoload :MyFontProcessor, "org/allbinary/graphics/font/MyFontProcessor" unless const_defined?(:MyFontProcessor, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Font; autoload :UpdateMyFontProcessor, "org/allbinary/graphics/font/UpdateMyFontProcessor" unless const_defined?(:UpdateMyFontProcessor, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Util; module Event; autoload :AllBinaryEventObject, "org/allbinary/logic/util/event/AllBinaryEventObject" unless const_defined?(:AllBinaryEventObject, false); end; end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
autoload :HighScore, "org/allbinary/game/score/HighScore" unless const_defined?(:HighScore, false)
autoload :HighScores, "org/allbinary/game/score/HighScores" unless const_defined?(:HighScores, false)
autoload :NullHighScoresSingletonFactory, "org/allbinary/game/score/NullHighScoresSingletonFactory" unless const_defined?(:NullHighScoresSingletonFactory, false)

end; end; end; end

