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
require "org/allbinary/game/score/HighScoresBase"

module ::Org; module Allbinary; module Game; module Score

class NoHighScoresFactory < HighScoresBase
    attr_accessor :logUtil, :NO_HIGH_SCORES

    def jfields_org_allbinary_game_score_NoHighScoresFactory
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @NO_HIGH_SCORES = Array.new(0, nil)
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_score_NoHighScoresFactory_instance
    end
    

    def initialize()
        super()
        jfields_org_allbinary_game_score_NoHighScoresFactory
    end
    

    def fetchHighScores(gameInfo, highScoresResultsListener)
        @logUtil.putF("Getting No HighScores", self, "fetchHighScores")
        highScoresResultsListener.setHighScoresArray(@NO_HIGH_SCORES)
    end
    java_overload :fetchHighScores, 2, -> { [::Org::Allbinary::Game::GameInfo, HighScoresResultsListener] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::GameInfo)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(HighScoresResultsListener)) end
    

    def createHighScoresHelper()
        return HighScoresHelperBase.new()
    end
    java_overload :createHighScoresHelper, 0

    def self.instance()
        NoHighScoresFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_score_NoHighScoresFactory_instance) ? @@jfields_org_allbinary_game_score_NoHighScoresFactory_instance : nil
    end

    def self.instance=(value)
        NoHighScoresFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_score_NoHighScoresFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_score_NoHighScoresFactory_instance = NoHighScoresFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            NoHighScoresFactory.java_static_fields
            return NoHighScoresFactory.const_get(name, false) if NoHighScoresFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Game; autoload :GameInfo, "org/allbinary/game/GameInfo" unless const_defined?(:GameInfo, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
autoload :HighScores, "org/allbinary/game/score/HighScores" unless const_defined?(:HighScores, false)
autoload :HighScoresHelperBase, "org/allbinary/game/score/HighScoresHelperBase" unless const_defined?(:HighScoresHelperBase, false)
autoload :HighScoresHelperBaseInterface, "org/allbinary/game/score/HighScoresHelperBaseInterface" unless const_defined?(:HighScoresHelperBaseInterface, false)
autoload :HighScoresResultsListener, "org/allbinary/game/score/HighScoresResultsListener" unless const_defined?(:HighScoresResultsListener, false)

begin
    NoHighScoresFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

