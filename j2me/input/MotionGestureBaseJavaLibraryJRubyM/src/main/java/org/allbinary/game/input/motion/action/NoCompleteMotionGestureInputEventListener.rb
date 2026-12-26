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
# package org.allbinary.game.input.motion.action

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/input/CompleteMotionGestureInputEventListener"

module ::Org; module Allbinary; module Game; module Input; module Motion; module Action

class NoCompleteMotionGestureInputEventListener < ::Org::Allbinary::Game::Input::CompleteMotionGestureInputEventListener
    

    def initialize()
        super()
    end
    

    def onEvent(eventObject)
        ::Org::Allbinary::Logic::Communication::Log::ForcedLogUtil.log(::Org::Allbinary::Logic::Util::Event::EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
    end
    java_overload :onEvent, 1, -> { [::Org::Allbinary::Logic::Util::Event::AllBinaryEventObject] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Logic::Util::Event::AllBinaryEventObject)) end
    

    def onCompleteMotionGestureInputEvent(completeMotionGestureInputEvent)
    end
    java_overload :onCompleteMotionGestureInputEvent, 1, -> { [::Org::Allbinary::Game::Input::CompleteMotionGestureInputEvent] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Input::CompleteMotionGestureInputEvent)) end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_input_motion_action_NoCompleteMotionGestureInputEventListener_instance
    end

    def self.instance()
        NoCompleteMotionGestureInputEventListener.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_input_motion_action_NoCompleteMotionGestureInputEventListener_instance) ? @@jfields_org_allbinary_game_input_motion_action_NoCompleteMotionGestureInputEventListener_instance : nil
    end

    def self.instance=(value)
        NoCompleteMotionGestureInputEventListener.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_input_motion_action_NoCompleteMotionGestureInputEventListener_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_input_motion_action_NoCompleteMotionGestureInputEventListener_instance = NoCompleteMotionGestureInputEventListener.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            NoCompleteMotionGestureInputEventListener.java_static_fields
            return NoCompleteMotionGestureInputEventListener.const_get(name, false) if NoCompleteMotionGestureInputEventListener.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Game; module Input; autoload :CompleteMotionGestureInputEvent, "org/allbinary/game/input/CompleteMotionGestureInputEvent" unless const_defined?(:CompleteMotionGestureInputEvent, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :ForcedLogUtil, "org/allbinary/logic/communication/log/ForcedLogUtil" unless const_defined?(:ForcedLogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Util; module Event; autoload :AllBinaryEventObject, "org/allbinary/logic/util/event/AllBinaryEventObject" unless const_defined?(:AllBinaryEventObject, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Util; module Event; autoload :EventStrings, "org/allbinary/logic/util/event/EventStrings" unless const_defined?(:EventStrings, false); end; end; end; end; end

begin
    NoCompleteMotionGestureInputEventListener.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

