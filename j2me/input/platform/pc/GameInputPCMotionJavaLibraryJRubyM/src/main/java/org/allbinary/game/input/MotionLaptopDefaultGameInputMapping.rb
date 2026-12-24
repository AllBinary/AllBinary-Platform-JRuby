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
require "org/allbinary/game/input/mapping/PersistentInputMapping"

module ::Org; module Allbinary; module Game; module Input

class MotionLaptopDefaultGameInputMapping < ::Org::Allbinary::Game::Input::Mapping::PersistentInputMapping
    

    def initialize()
        super(::Org::Allbinary::Game::Configuration::Persistance::GamePersistanceStrings.getInstance().DEFAULT_INPUT_MAPPING_RECORD_ID)
        pcKeyFactory = PCKeyFactory.getInstance()
        inputToGameKeyMapping = self.getInputMapping()
        gameKeyFactory = GameKeyFactory.getInstance()
        touchMotionGestureFactory = ::Org::Allbinary::Input::Motion::Gesture::TouchMotionGestureFactory.getInstance()
        basicTouchInputFactory = ::Org::Allbinary::Input::Motion::Button::BasicTouchInputFactory.getInstance()
        inputToGameKeyMapping.add(gameKeyFactory.FIRE, pcKeyFactory.ENTER)
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM1, pcKeyFactory.FOUR)
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM1, pcKeyFactory._P)
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM1, pcKeyFactory.p)
        inputToGameKeyMapping.add(gameKeyFactory.UP, pcKeyFactory.DPAD_UP)
        inputToGameKeyMapping.add(gameKeyFactory.DOWN, pcKeyFactory.DPAD_DOWN)
        inputToGameKeyMapping.add(gameKeyFactory.LEFT, pcKeyFactory.DPAD_LEFT)
        inputToGameKeyMapping.add(gameKeyFactory.RIGHT, pcKeyFactory.DPAD_RIGHT)
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM7, pcKeyFactory._Y)
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM9, pcKeyFactory._I)
        inputToGameKeyMapping.add(gameKeyFactory.UP, pcKeyFactory._U)
        inputToGameKeyMapping.add(gameKeyFactory.LEFT, pcKeyFactory._H)
        inputToGameKeyMapping.add(gameKeyFactory.RIGHT, pcKeyFactory._J)
        inputToGameKeyMapping.add(gameKeyFactory.DOWN, pcKeyFactory._N)
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM5, pcKeyFactory._M)
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM7, pcKeyFactory.y)
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM9, pcKeyFactory.i)
        inputToGameKeyMapping.add(gameKeyFactory.UP, pcKeyFactory.u)
        inputToGameKeyMapping.add(gameKeyFactory.LEFT, pcKeyFactory.h)
        inputToGameKeyMapping.add(gameKeyFactory.RIGHT, pcKeyFactory.j)
        inputToGameKeyMapping.add(gameKeyFactory.DOWN, pcKeyFactory.n)
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM5, pcKeyFactory.m)
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM7, pcKeyFactory._Q)
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM9, pcKeyFactory._E)
        inputToGameKeyMapping.add(gameKeyFactory.UP, pcKeyFactory._W)
        inputToGameKeyMapping.add(gameKeyFactory.LEFT, pcKeyFactory._A)
        inputToGameKeyMapping.add(gameKeyFactory.RIGHT, pcKeyFactory._D)
        inputToGameKeyMapping.add(gameKeyFactory.DOWN, pcKeyFactory._S)
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM5, pcKeyFactory._X)
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM7, pcKeyFactory.q)
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM9, pcKeyFactory.e)
        inputToGameKeyMapping.add(gameKeyFactory.UP, pcKeyFactory.w)
        inputToGameKeyMapping.add(gameKeyFactory.LEFT, pcKeyFactory.a)
        inputToGameKeyMapping.add(gameKeyFactory.RIGHT, pcKeyFactory.d)
        inputToGameKeyMapping.add(gameKeyFactory.DOWN, pcKeyFactory.s)
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM5, pcKeyFactory.x)
        inputToGameKeyMapping.add(gameKeyFactory.UP, touchMotionGestureFactory.UP)
        inputToGameKeyMapping.add(gameKeyFactory.DOWN, touchMotionGestureFactory.DOWN)
        inputToGameKeyMapping.add(gameKeyFactory.LEFT, touchMotionGestureFactory.LEFT)
        inputToGameKeyMapping.add(gameKeyFactory.RIGHT, touchMotionGestureFactory.RIGHT)
        inputToGameKeyMapping.add(gameKeyFactory.UP, basicTouchInputFactory.UP)
        inputToGameKeyMapping.add(gameKeyFactory.LEFT, basicTouchInputFactory.LEFT)
        inputToGameKeyMapping.add(gameKeyFactory.RIGHT, basicTouchInputFactory.RIGHT)
        inputToGameKeyMapping.add(gameKeyFactory.DOWN, basicTouchInputFactory.DOWN)
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM0, basicTouchInputFactory.SPECIAL_BUTTON_FIVE)
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM7, basicTouchInputFactory.SPECIAL_BUTTON_FOUR)
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM9, basicTouchInputFactory.SPECIAL_BUTTON_THREE)
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM1, basicTouchInputFactory.SPECIAL_BUTTON_TWO)
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM3, basicTouchInputFactory.SPECIAL_BUTTON_ONE)
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM2, basicTouchInputFactory.SPECIAL_BUTTON_SIX)
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM3, pcKeyFactory.THREE)
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM0, pcKeyFactory.ZERO)
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM0, pcKeyFactory.ONE)
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM0, pcKeyFactory.SPACE)
        inputToGameKeyMapping.add(gameKeyFactory.KEY_POUND, pcKeyFactory.DEL)
        inputToGameKeyMapping.add(gameKeyFactory.KEY_POUND, pcKeyFactory.TWO)
        inputToGameKeyMapping.add(gameKeyFactory.KEY_STAR, pcKeyFactory.ESCAPE)
        inputToGameKeyMapping.add(gameKeyFactory.KEY_STAR, pcKeyFactory.STAR)
        inputToGameKeyMapping.add(gameKeyFactory.LEVEL_DOWN, pcKeyFactory.COMMA)
        inputToGameKeyMapping.add(gameKeyFactory.LEVEL_UP, pcKeyFactory.PERIOD)
    end
end

module ::Org; module Allbinary; module Game; module Configuration; module Persistance; autoload :GamePersistanceStrings, "org/allbinary/game/configuration/persistance/GamePersistanceStrings" unless const_defined?(:GamePersistanceStrings, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Input; module Mapping; autoload :InputToGameKeyMapping, "org/allbinary/game/input/mapping/InputToGameKeyMapping" unless const_defined?(:InputToGameKeyMapping, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Button; autoload :BasicTouchInputFactory, "org/allbinary/input/motion/button/BasicTouchInputFactory" unless const_defined?(:BasicTouchInputFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; autoload :TouchMotionGestureFactory, "org/allbinary/input/motion/gesture/TouchMotionGestureFactory" unless const_defined?(:TouchMotionGestureFactory, false); end; end; end; end; end
autoload :GameKeyFactory, "org/allbinary/game/input/GameKeyFactory" unless const_defined?(:GameKeyFactory, false)
autoload :PCKeyFactory, "org/allbinary/game/input/PCKeyFactory" unless const_defined?(:PCKeyFactory, false)

end; end; end; end

