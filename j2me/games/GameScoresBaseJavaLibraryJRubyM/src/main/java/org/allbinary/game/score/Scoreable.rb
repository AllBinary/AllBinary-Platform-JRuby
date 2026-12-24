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
require "java/lang/JavaArithmetic"
require "org/allbinary/game/score/ScoreableInterface"

module ::Org; module Allbinary; module Game; module Score

class Scoreable
    include ScoreableInterface
    attr_accessor :points

    def jfields_org_allbinary_game_score_Scoreable
        @points = 0 unless instance_variable_defined?(:@points)
    end
    

    def initialize(points)
        jfields_org_allbinary_game_score_Scoreable
        @points = points
    end
    

    def addPoints(points)
        @points = ((((@points + points) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    java_overload :addPoints, 1
    

    def removePoints(points)
        @points = ((((@points - points) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    java_overload :removePoints, 1
    

    def setPoints(points)
        @points = points
    end
    java_overload :setPoints, 1
    

    def getPoints()
        return @points
    end
    java_overload :getPoints, 0

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:ID, ::Org::Allbinary::Logic::MathPackage::SmallIntegerSingletonFactory.getInstance().getAt(3))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:ID].include?(name)
            Scoreable.java_static_fields
            return Scoreable.const_get(name, false) if Scoreable.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module MathPackage; autoload :SmallIntegerSingletonFactory, "org/allbinary/logic/math/SmallIntegerSingletonFactory" unless const_defined?(:SmallIntegerSingletonFactory, false); end; end; end; end

begin
    Scoreable.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

