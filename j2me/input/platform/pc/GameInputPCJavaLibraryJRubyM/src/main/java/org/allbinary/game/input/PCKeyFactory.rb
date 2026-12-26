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
# package org.allbinary.game.input

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Input

class PCKeyFactory
    attr_accessor :keyEventWrapper, :UNKNOWN, :ENTER, :_A, :_B, :_C, :_D, :_E, :_F, :_G, :_H, :_I, :_J, :_K, :_L, :_M, :_N, :_O, :_P, :_Q, :_R, :_S, :_T, :_U, :_V, :_W, :_X, :_Y, :_Z, :a, :b, :c, :d, :e, :f, :g, :h, :i, :j, :k, :l, :m, :n, :o, :p, :q, :r, :s, :t, :u, :v, :w, :x, :y, :z, :ZERO, :ONE, :TWO, :THREE, :FOUR, :FIVE, :SIX, :SEVEN, :EIGHT, :NINE, :DPAD_UP, :DPAD_DOWN, :DPAD_LEFT, :DPAD_RIGHT, :DPAD_UP2, :DPAD_DOWN2, :DPAD_LEFT2, :DPAD_RIGHT2, :COMMA, :SPACE, :DEL, :STAR, :QUESTION, :PERIOD, :ESCAPE, :BACK_SPACE

    def jfields_org_allbinary_game_input_PCKeyFactory
        @keyEventWrapper = ABKeyEventWrapper.getInstance()
        @UNKNOWN = PCGameKey.new(@keyEventWrapper.VK_UNDEFINED, "UNKNOWN")
        @ENTER = PCGameKey.new(5, "Enter")
        @_A = PCGameKey.new(@keyEventWrapper.VK_A, "A")
        @_B = PCGameKey.new(@keyEventWrapper.VK_B, "B")
        @_C = PCGameKey.new(@keyEventWrapper.VK_C, "C")
        @_D = PCGameKey.new(@keyEventWrapper.VK_D, "D")
        @_E = PCGameKey.new(@keyEventWrapper.VK_E, "E")
        @_F = PCGameKey.new(@keyEventWrapper.VK_F, "F")
        @_G = PCGameKey.new(@keyEventWrapper.VK_G, "G")
        @_H = PCGameKey.new(@keyEventWrapper.VK_H, "H")
        @_I = PCGameKey.new(@keyEventWrapper.VK_I, "I")
        @_J = PCGameKey.new(@keyEventWrapper.VK_J, "J")
        @_K = PCGameKey.new(@keyEventWrapper.VK_K, "K")
        @_L = PCGameKey.new(@keyEventWrapper.VK_L, "L")
        @_M = PCGameKey.new(@keyEventWrapper.VK_M, "M")
        @_N = PCGameKey.new(@keyEventWrapper.VK_N, "N")
        @_O = PCGameKey.new(@keyEventWrapper.VK_O, "O")
        @_P = PCGameKey.new(@keyEventWrapper.VK_P, "P")
        @_Q = PCGameKey.new(@keyEventWrapper.VK_Q, "Q")
        @_R = PCGameKey.new(@keyEventWrapper.VK_R, "R")
        @_S = PCGameKey.new(@keyEventWrapper.VK_S, "S")
        @_T = PCGameKey.new(@keyEventWrapper.VK_T, "T")
        @_U = PCGameKey.new(@keyEventWrapper.VK_U, "U")
        @_V = PCGameKey.new(@keyEventWrapper.VK_V, "V")
        @_W = PCGameKey.new(@keyEventWrapper.VK_W, "W")
        @_X = PCGameKey.new(@keyEventWrapper.VK_X, "X")
        @_Y = PCGameKey.new(@keyEventWrapper.VK_Y, "Y")
        @_Z = PCGameKey.new(@keyEventWrapper.VK_Z, "Z")
        @a = PCGameKey.new(97, "a")
        @b = PCGameKey.new(98, "b")
        @c = PCGameKey.new(99, "c")
        @d = PCGameKey.new(100, "d")
        @e = PCGameKey.new(101, "e")
        @f = PCGameKey.new(102, "f")
        @g = PCGameKey.new(103, "g")
        @h = PCGameKey.new(104, "h")
        @i = PCGameKey.new(105, "i")
        @j = PCGameKey.new(106, "j")
        @k = PCGameKey.new(107, "k")
        @l = PCGameKey.new(108, "l")
        @m = PCGameKey.new(109, "m")
        @n = PCGameKey.new(110, "n")
        @o = PCGameKey.new(111, "o")
        @p = PCGameKey.new(112, "p")
        @q = PCGameKey.new(113, "q")
        @r = PCGameKey.new(114, "r")
        @s = PCGameKey.new(115, "s")
        @t = PCGameKey.new(116, "t")
        @u = PCGameKey.new(117, "u")
        @v = PCGameKey.new(118, "v")
        @w = PCGameKey.new(119, "w")
        @x = PCGameKey.new(120, ::Org::Allbinary::MathPackage::PositionStrings.getInstance().X)
        @y = PCGameKey.new(121, ::Org::Allbinary::MathPackage::PositionStrings.getInstance().Y)
        @z = PCGameKey.new(122, "z")
        @ZERO = PCGameKey.new(@keyEventWrapper.VK_0, ::Org::Allbinary::StringPackage::CommonPhoneStrings.getInstance().ZERO)
        @ONE = PCGameKey.new(@keyEventWrapper.VK_1, ::Org::Allbinary::StringPackage::CommonPhoneStrings.getInstance().ONE)
        @TWO = PCGameKey.new(@keyEventWrapper.VK_2, ::Org::Allbinary::StringPackage::CommonPhoneStrings.getInstance().TWO)
        @THREE = PCGameKey.new(@keyEventWrapper.VK_3, ::Org::Allbinary::StringPackage::CommonPhoneStrings.getInstance().THREE)
        @FOUR = PCGameKey.new(@keyEventWrapper.VK_4, ::Org::Allbinary::StringPackage::CommonPhoneStrings.getInstance().FOUR)
        @FIVE = PCGameKey.new(@keyEventWrapper.VK_5, ::Org::Allbinary::StringPackage::CommonPhoneStrings.getInstance().FIVE)
        @SIX = PCGameKey.new(@keyEventWrapper.VK_6, ::Org::Allbinary::StringPackage::CommonPhoneStrings.getInstance().SIX)
        @SEVEN = PCGameKey.new(@keyEventWrapper.VK_7, ::Org::Allbinary::StringPackage::CommonPhoneStrings.getInstance().SEVEN)
        @EIGHT = PCGameKey.new(@keyEventWrapper.VK_8, ::Org::Allbinary::StringPackage::CommonPhoneStrings.getInstance().EIGHT)
        @NINE = PCGameKey.new(@keyEventWrapper.VK_9, ::Org::Allbinary::StringPackage::CommonPhoneStrings.getInstance().NINE)
        @DPAD_UP = PCGameKey.new(@keyEventWrapper.VK_UP, ::Org::Allbinary::StringPackage::CommonPhoneStrings.getInstance().UP)
        @DPAD_DOWN = PCGameKey.new(@keyEventWrapper.VK_DOWN, ::Org::Allbinary::StringPackage::CommonPhoneStrings.getInstance().DOWN)
        @DPAD_LEFT = PCGameKey.new(@keyEventWrapper.VK_LEFT, ::Org::Allbinary::StringPackage::CommonPhoneStrings.getInstance().LEFT)
        @DPAD_RIGHT = PCGameKey.new(@keyEventWrapper.VK_RIGHT, ::Org::Allbinary::StringPackage::CommonPhoneStrings.getInstance().RIGHT)
        @DPAD_UP2 = @DPAD_UP
        @DPAD_DOWN2 = @DPAD_DOWN
        @DPAD_LEFT2 = @DPAD_LEFT
        @DPAD_RIGHT2 = @DPAD_RIGHT
        @COMMA = PCGameKey.new(@keyEventWrapper.VK_COMMA, "COMMA")
        @SPACE = PCGameKey.new(@keyEventWrapper.VK_SPACE, "SPACE")
        @DEL = PCGameKey.new(@keyEventWrapper.VK_DELETE, "DEL")
        @STAR = PCGameKey.new(42, ::Org::Allbinary::StringPackage::CommonPhoneStrings.getInstance().STAR)
        @QUESTION = PCGameKey.new(47, "?")
        @PERIOD = PCGameKey.new(@keyEventWrapper.VK_PERIOD, ::Org::Allbinary::StringPackage::CommonSeps.getInstance().PERIOD)
        @ESCAPE = PCGameKey.new(@keyEventWrapper.VK_ESCAPE, "Esc")
        @BACK_SPACE = PCGameKey.new(@keyEventWrapper.VK_BACK_SPACE, "Backspace")
    end

    def initialize
        jfields_org_allbinary_game_input_PCKeyFactory
    end
    

    def self.getInstance()
        return SINGLETON
    end
    

    def isSubmission(input)
        if input == @ENTER
            return true
        end
        return false
    end
    

    def isDelete(input)
        if input == @DEL
            return true
        end
        return false
    end
    

    def isBackSpace(input)
        if input == @BACK_SPACE
            return true
        end
        return false
    end
    

    def isUp(input)
        if input == @DPAD_UP || input == @DPAD_UP2
            return true
        end
        return false
    end
    

    def isDown(input)
        if input == @DPAD_DOWN || input == @DPAD_DOWN2
            return true
        end
        return false
    end
    

    def isLeft(input)
        if input == @DPAD_LEFT || input == @DPAD_LEFT2
            return true
        end
        return false
    end
    

    def isRight(input)
        if input == @DPAD_RIGHT || input == @DPAD_RIGHT2
            return true
        end
        return false
    end
    

    def isEnter(input)
        if input == @ENTER
            return true
        end
        return false
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:SINGLETON, PCKeyFactory.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:SINGLETON].include?(name)
            PCKeyFactory.java_static_fields
            return PCKeyFactory.const_get(name, false) if PCKeyFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module MathPackage; autoload :PositionStrings, "org/allbinary/math/PositionStrings" unless const_defined?(:PositionStrings, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonPhoneStrings, "org/allbinary/string/CommonPhoneStrings" unless const_defined?(:CommonPhoneStrings, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
autoload :ABKeyEventWrapper, "org/allbinary/game/input/ABKeyEventWrapper" unless const_defined?(:ABKeyEventWrapper, false)
autoload :Input, "org/allbinary/game/input/Input" unless const_defined?(:Input, false)
autoload :PCGameKey, "org/allbinary/game/input/PCGameKey" unless const_defined?(:PCGameKey, false)

begin
    PCKeyFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

