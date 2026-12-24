# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.emulator.device

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Emulator; module Device

class TrueTypeFontUtilBase
    attr_accessor :shortPattern, :patternAsBytes, :pattern, :charArray, :_characterWidth, :characterArray, :size, :lastCapIndex, :currentFont, :scale, :CELLS_PER_ROW, :fontSize, :baseCharWidth, :cellSize, :textureSize, :actualCellsPerRow

    def jfields_org_allbinary_emulator_device_TrueTypeFontUtilBase
        @shortPattern = nil unless instance_variable_defined?(:@shortPattern)
        @patternAsBytes = [32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 32, 32, 32, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 32, 32, 32, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 32, 32, 32, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 32, 32, 32, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 32, 32, 32, 33, 36, 37, 96, (((-62).to_i + 128) % 256 - 128), (((-84).to_i + 128) % 256 - 128), (((-62).to_i + 128) % 256 - 128), (((-84).to_i + 128) % 256 - 128), 34, (((-62).to_i + 128) % 256 - 128), (((-93).to_i + 128) % 256 - 128), (((-62).to_i + 128) % 256 - 128), (((-93).to_i + 128) % 256 - 128), 94, 38, 42, 40, 32, 32, 32, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 32, 32, 32, 64, 126, 44, 47, 60, 62, 92, 124, (((-62).to_i + 128) % 256 - 128), (((-82).to_i + 128) % 256 - 128), (((-62).to_i + 128) % 256 - 128), (((-82).to_i + 128) % 256 - 128), (((-62).to_i + 128) % 256 - 128), (((-87).to_i + 128) % 256 - 128), (((-62).to_i + 128) % 256 - 128), (((-87).to_i + 128) % 256 - 128)]
        @pattern = @patternAsBytes.pack("c*").force_encoding("UTF-8")
        @charArray = [0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x6f, 0x50, 0x56, 0x6b, 0x51, 0x52, 0x5a, 0x6a, 0x5c, 0x60, 0x5b, 0x62, 0x72, 0x63, 0x4b, 0x73, 0x1, 0x2, 0x3, 0x4, 0x5, 0x6, 0x7, 0x8, 0x9, 0xa, 0x6c, 0x69, 0x74, 0x64, 0x75, 0x4c, 0x70, 0xb, 0xc, 0x10, 0x11, 0x12, 0x13, 0x14, 0x15, 0x16, 0x17, 0x18, 0x19, 0x1a, 0x1b, 0x1c, 0x20, 0x21, 0x22, 0x23, 0x24, 0x25, 0x26, 0x27, 0x28, 0x29, 0x2a, 0x65, 0x76, 0x66, 0x59, 0x61, 0x53, 0x2b, 0x2c, 0x30, 0x31, 0x32, 0x33, 0x34, 0x35, 0x36, 0x37, 0x38, 0x39, 0x3a, 0x3b, 0x3c, 0x40, 0x41, 0x42, 0x43, 0x44, 0x45, 0x46, 0x47, 0x48, 0x49, 0x4a, 0x67, 0x77, 0x68, 0x71, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x58, 0x0, 0x0, 0x0, 0x0, 0x0, 0x7b, 0x0, 0x0, 0x55, 0x0, 0x79, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0]
        @_characterWidth = (Array.new(@pattern.length, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @characterArray = (Array.new(1, "\0")).tap { |java_array| java_array.instance_variable_set(:@java_component, :C) }
        @size = @pattern.length
        @lastCapIndex = (@pattern.index("Z") || -1)
        @currentFont = ::Javax::Microedition::Lcdui::Font.getDefaultFont()
        @scale = 0 unless instance_variable_defined?(:@scale)
        @CELLS_PER_ROW = 0 unless instance_variable_defined?(:@CELLS_PER_ROW)
        @fontSize = 0 unless instance_variable_defined?(:@fontSize)
        @baseCharWidth = 0 unless instance_variable_defined?(:@baseCharWidth)
        @cellSize = 0 unless instance_variable_defined?(:@cellSize)
        @textureSize = 0 unless instance_variable_defined?(:@textureSize)
        @actualCellsPerRow = 0 unless instance_variable_defined?(:@actualCellsPerRow)
    end
    

    def initialize(scale)
        jfields_org_allbinary_emulator_device_TrueTypeFontUtilBase
        shortPattern = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING
        if ::Org::Allbinary::AvianUtil.isAvian()
            shortPatterAsByteArray = [32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 33, 36, 37, 96, (((-62).to_i + 128) % 256 - 128), (((-84).to_i + 128) % 256 - 128), (((-62).to_i + 128) % 256 - 128), (((-84).to_i + 128) % 256 - 128), 34, (((-62).to_i + 128) % 256 - 128), (((-93).to_i + 128) % 256 - 128), (((-62).to_i + 128) % 256 - 128), (((-93).to_i + 128) % 256 - 128), 94, 38, 42, 40, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 64, 126, 44, 47, 60, 62, 92, 124, (((-62).to_i + 128) % 256 - 128), (((-82).to_i + 128) % 256 - 128), (((-62).to_i + 128) % 256 - 128), (((-82).to_i + 128) % 256 - 128), (((-62).to_i + 128) % 256 - 128), (((-87).to_i + 128) % 256 - 128), (((-62).to_i + 128) % 256 - 128), (((-87).to_i + 128) % 256 - 128)]
            shortPattern = shortPatterAsByteArray.pack("c*").force_encoding("UTF-8")
        else
            shortPatterAsByteArray = [32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 33, 36, 37, 96, (((-62).to_i + 128) % 256 - 128), (((-84).to_i + 128) % 256 - 128), 34, (((-62).to_i + 128) % 256 - 128), (((-93).to_i + 128) % 256 - 128), 94, 38, 42, 40, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 64, 126, 44, 47, 60, 62, 92, 124, (((-62).to_i + 128) % 256 - 128), (((-82).to_i + 128) % 256 - 128), (((-62).to_i + 128) % 256 - 128), (((-87).to_i + 128) % 256 - 128)]
            shortPattern = shortPatterAsByteArray.pack("c*").force_encoding("UTF-8")
        end
        @shortPattern = shortPattern
        @scale = scale
        @CELLS_PER_ROW = 16
        @fontSize = (((((20 + 6) * @scale) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        @baseCharWidth = ((((@fontSize + (6 * @scale)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        @cellSize = ((((@fontSize + (6 * @scale)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        @textureSize = self.getAsTextureSize(((((@CELLS_PER_ROW * @cellSize) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        @actualCellsPerRow = (@textureSize).java_idiv(@cellSize)
    end
    

    def getAsTextureSize(textureSize)
        if textureSize <= 64
            textureSize = 64
        elsif textureSize <= 128
            textureSize = 128
        elsif textureSize <= 256
            textureSize = 256
        elsif textureSize <= 512
            textureSize = 512
        elsif textureSize <= 1024
            textureSize = 1024
        end
        return textureSize
    end
    

    def getCellSize(cellSize)
        if cellSize <= 16
            cellSize = 16
        elsif cellSize <= 32
            cellSize = 32
        elsif cellSize <= 64
            cellSize = 64
        elsif cellSize <= 128
            cellSize = 128
        elsif cellSize <= 256
            cellSize = 256
        end
        return cellSize
    end
    

    def getYOffset()
        return ((((((@scale - 1) * @cellSize) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Font, "javax/microedition/lcdui/Font" unless const_defined?(:Font, false); end; end; end
module ::Org; module Allbinary; autoload :AvianUtil, "org/allbinary/AvianUtil" unless const_defined?(:AvianUtil, false); end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end

end; end; end; end

