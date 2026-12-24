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
# package org.allbinary.game.score.remote

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Score; module Remote

class RemoteHighScoresProcessorFactory
    

    def self.getInstance()
        return SINGLETON
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:SINGLETON, RemoteHighScoresProcessor.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:SINGLETON].include?(name)
            RemoteHighScoresProcessorFactory.java_static_fields
            return RemoteHighScoresProcessorFactory.const_get(name, false) if RemoteHighScoresProcessorFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :RemoteHighScoresProcessor, "org/allbinary/game/score/remote/RemoteHighScoresProcessor" unless const_defined?(:RemoteHighScoresProcessor, false)
autoload :RemoteHighScoresProcessorInterface, "org/allbinary/game/score/remote/RemoteHighScoresProcessorInterface" unless const_defined?(:RemoteHighScoresProcessorInterface, false)

begin
    RemoteHighScoresProcessorFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

