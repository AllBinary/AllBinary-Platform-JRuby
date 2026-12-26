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
# package org.allbinary.input.motion.button

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/graphics/paint/Paintable"

module ::Org; module Allbinary; module Input; module Motion; module Button

class TouchButtonsMappingPaintable < ::Org::Allbinary::Graphics::Paint::Paintable
    attr_accessor :logUtil, :foregroundColor, :paintableTable, :touchButtonLocationHelper

    def jfields_org_allbinary_input_motion_button_TouchButtonsMappingPaintable
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @foregroundColor = 0 unless instance_variable_defined?(:@foregroundColor)
        @paintableTable = Array.new(0) { Array.new(0, nil) }
        @touchButtonLocationHelper = TouchButtonLocationHelper.new()
    end
    

    def initialize(basicColor)
        super()
        jfields_org_allbinary_input_motion_button_TouchButtonsMappingPaintable
        @foregroundColor = basicColor.to_i
        self.init()
    end
    

    def init()
        begin
            @paintableTable = self.createPaintableTable()
        rescue StandardError => e
            commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
            @logUtil.put(commonStrings.EXCEPTION, self, "updateRectangle", e)
        end
    end
    java_overload :init, 0
    

    # throws Exception
    def createPaintableTable()
        totalColumns = @touchButtonLocationHelper.getTotalColumns()
        totalRows = @touchButtonLocationHelper.getTotalRows()
        paintableTable = Array.new(totalColumns) { Array.new(totalRows, nil) }
        cellPositionFactory = ::Org::Allbinary::Graphics::CellPositionFactory.getInstance()
        commonButtons = CommonButtons.getInstance()
        index = ((((totalColumns - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while index >= 0
            rowIndex = ((((totalRows - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            while rowIndex >= 0
                @paintableTable[index][rowIndex] = TouchButton.createButton(BasicTouchInputFactory.getInstance().NONE, TouchButtonBlankResource.getInstance(), commonButtons.NORMAL_BUTTON, cellPositionFactory.getInstanceColRow(index, rowIndex), @touchButtonLocationHelper.getColumnsRemainderHalf(), @touchButtonLocationHelper.getRowsRemainderHalf())
                rowIndex = ((((rowIndex - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        return paintableTable
    end
    java_overload :createPaintableTable, 0
    

    def paint(graphics)
        totalColumns = @touchButtonLocationHelper.getTotalColumns()
        totalRows = @touchButtonLocationHelper.getTotalRows()
        index = ((((totalColumns - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while index >= 0
            rowIndex = ((((totalRows - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            while rowIndex >= 0
                @paintableTable[index][rowIndex].paint(graphics)
                rowIndex = ((((rowIndex - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
    end
    java_overload :paint, 1, -> { [::Javax::Microedition::Lcdui::Graphics] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :CellPositionFactory, "org/allbinary/graphics/CellPositionFactory" unless const_defined?(:CellPositionFactory, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
autoload :BasicTouchInputFactory, "org/allbinary/input/motion/button/BasicTouchInputFactory" unless const_defined?(:BasicTouchInputFactory, false)
autoload :CommonButtons, "org/allbinary/input/motion/button/CommonButtons" unless const_defined?(:CommonButtons, false)
autoload :TouchButton, "org/allbinary/input/motion/button/TouchButton" unless const_defined?(:TouchButton, false)
autoload :TouchButtonBlankResource, "org/allbinary/input/motion/button/TouchButtonBlankResource" unless const_defined?(:TouchButtonBlankResource, false)
autoload :TouchButtonLocationHelper, "org/allbinary/input/motion/button/TouchButtonLocationHelper" unless const_defined?(:TouchButtonLocationHelper, false)

end; end; end; end; end

