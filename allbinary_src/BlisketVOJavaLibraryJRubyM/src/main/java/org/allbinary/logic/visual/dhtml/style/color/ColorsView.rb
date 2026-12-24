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
# package org.allbinary.logic.visual.dhtml.style.color

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/data/tree/dom/DomNodeInterface"

module ::Org; module Allbinary; module Logic; module Visual; module Dhtml; module Style; module Color

class ColorsView
    include ::Org::Allbinary::DataPackage::Tree::Dom::DomNodeInterface
    attr_accessor :commonPhoneStrings, :HEXRADIX, :MAX, :delta

    def jfields_org_allbinary_logic_visual_dhtml_style_color_ColorsView
        @commonPhoneStrings = ::Org::Allbinary::StringPackage::CommonPhoneStrings.getInstance()
        @HEXRADIX = 16
        @MAX = 255
        @delta = 20
    end
    

    def initialize()
        jfields_org_allbinary_logic_visual_dhtml_style_color_ColorsView
    end
    

    # throws Exception
    def getColorNode(document, redIndex, greenIndex, blueIndex)
        hexColorStringBuffer = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
        if redIndex < @HEXRADIX
            hexColorStringBuffer.append(@commonPhoneStrings.ZERO)
        end
        hexColorStringBuffer.append(Integer.toString(redIndex, @HEXRADIX))
        if greenIndex < @HEXRADIX
            hexColorStringBuffer.append(@commonPhoneStrings.ZERO)
        end
        hexColorStringBuffer.append(Integer.toString(greenIndex, @HEXRADIX))
        if blueIndex < @HEXRADIX
            hexColorStringBuffer.append(@commonPhoneStrings.ZERO)
        end
        hexColorStringBuffer.append(Integer.toString(blueIndex, @HEXRADIX))
        colorNode = ::Org::Allbinary::DataPackage::Tree::Dom::ModDomHelper.createNameValueNodes(document, ColorData.getInstance().NAME, hexColorStringBuffer.to_s)
        return colorNode
    end
    java_overload :getColorNode, 4
    

    # throws Exception
    def toXmlNode(document)
        node = ::Org::Allbinary::DataPackage::Tree::Dom::ModDomHelper.createNameValueNodes(document, ColorsData.getInstance().NAME, "RGB Colors In Hex")
        blackNode = ::Org::Allbinary::DataPackage::Tree::Dom::ModDomHelper.createNameValueNodes(document, ColorData.getInstance().NAME, "000000")
        node.appendChild(blackNode)
        index = 0
        while index < @MAX
            hexColorStringBuffer = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
            if index < @HEXRADIX
                hexColorStringBuffer.append(@commonPhoneStrings.ZERO)
            end
            hexColorStringBuffer.append(Integer.toString(index, @HEXRADIX))
            if index < @HEXRADIX
                hexColorStringBuffer.append(@commonPhoneStrings.ZERO)
            end
            hexColorStringBuffer.append(Integer.toString(index, @HEXRADIX))
            if index < @HEXRADIX
                hexColorStringBuffer.append(@commonPhoneStrings.ZERO)
            end
            hexColorStringBuffer.append(Integer.toString(index, @HEXRADIX))
            colorNode = ::Org::Allbinary::DataPackage::Tree::Dom::ModDomHelper.createNameValueNodes(document, ColorData.getInstance().NAME, hexColorStringBuffer.to_s)
            node.appendChild(colorNode)
            index = ((((index + @delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        whiteNode = ::Org::Allbinary::DataPackage::Tree::Dom::ModDomHelper.createNameValueNodes(document, ColorData.getInstance().NAME, "FFFFFF")
        node.appendChild(whiteNode)
        blueIndex = (@MAX).java_div(2)
        while blueIndex < @MAX
            greenIndex = 0
            while greenIndex < (@MAX).java_div(2)
                redIndex = 0
                while redIndex < (@MAX).java_div(2)
                    node.appendChild(self.getColorNode(document, redIndex, greenIndex, blueIndex))
                    redIndex = ((((redIndex + @delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
                greenIndex = ((((greenIndex + @delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            blueIndex = ((((blueIndex + @delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        redIndex = (@MAX).java_div(2)
        while redIndex < @MAX
            greenIndex = 0
            while greenIndex < (@MAX).java_div(2)
                blueIndex = 0
                while blueIndex < (@MAX).java_div(2)
                    node.appendChild(self.getColorNode(document, redIndex, greenIndex, blueIndex))
                    blueIndex = ((((blueIndex + @delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
                greenIndex = ((((greenIndex + @delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            redIndex = ((((redIndex + @delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        greenIndex = (@MAX).java_div(2)
        while greenIndex < @MAX
            redIndex = 0
            while redIndex < (@MAX).java_div(2)
                blueIndex = 0
                while blueIndex < (@MAX).java_div(2)
                    node.appendChild(self.getColorNode(document, redIndex, greenIndex, blueIndex))
                    blueIndex = ((((blueIndex + @delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
                redIndex = ((((redIndex + @delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            greenIndex = ((((greenIndex + @delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        greenIndex = 0
        while greenIndex < @MAX
            redIndex = 0
            while redIndex < @MAX
                blueIndex = 0
                while blueIndex < @MAX
                    node.appendChild(self.getColorNode(document, redIndex, greenIndex, blueIndex))
                    blueIndex = ((((blueIndex + ((((2 * @delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
                redIndex = ((((redIndex + ((((2 * @delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            greenIndex = ((((greenIndex + ((((2 * @delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        return node
    end
    java_overload :toXmlNode, 1
end

module ::Org; module Allbinary; module DataPackage; module Tree; module Dom; autoload :ModDomHelper, "org/allbinary/data/tree/dom/ModDomHelper" unless const_defined?(:ModDomHelper, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonPhoneStrings, "org/allbinary/string/CommonPhoneStrings" unless const_defined?(:CommonPhoneStrings, false); end; end; end
module ::Org; module W3c; module Dom; autoload :Document, "org/w3c/dom/Document" unless const_defined?(:Document, false); end; end; end
module ::Org; module W3c; module Dom; autoload :Node, "org/w3c/dom/Node" unless const_defined?(:Node, false); end; end; end
autoload :ColorData, "org/allbinary/logic/visual/dhtml/style/color/ColorData" unless const_defined?(:ColorData, false)
autoload :ColorsData, "org/allbinary/logic/visual/dhtml/style/color/ColorsData" unless const_defined?(:ColorsData, false)

end; end; end; end; end; end; end

