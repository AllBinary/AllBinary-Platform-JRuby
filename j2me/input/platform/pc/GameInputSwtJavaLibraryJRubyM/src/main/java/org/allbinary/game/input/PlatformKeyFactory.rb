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

class PlatformKeyFactory
    

    def self.getInstance()
        if @@instance == ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            @@instance = PlatformKeyFactory.new()
        end
        return @@instance
    end
    

    def getString(keyCode)
        return PCGameKey.getString(keyCode)
    end
    

    def isSubmission(input)
        return PCKeyFactory.getInstance().isSubmission(input)
    end
    

    def isDelete(input)
        return PCKeyFactory.getInstance().isDelete(input)
    end
    

    def isBackSpace(input)
        return PCKeyFactory.getInstance().isBackSpace(input)
    end
    

    def isUp(input)
        return PCKeyFactory.getInstance().isUp(input)
    end
    

    def isDown(input)
        return PCKeyFactory.getInstance().isDown(input)
    end
    

    def isEnter(input)
        return PCKeyFactory.getInstance().isEnter(input)
    end
    

    def isLeft(input)
        return PCKeyFactory.getInstance().isLeft(input)
    end
    

    def isRight(input)
        return PCKeyFactory.getInstance().isRight(input)
    end

    def self.instance()
        PlatformKeyFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        PlatformKeyFactory.java_static_fields unless @java_static_fields_started
        @@instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@instance = ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            PlatformKeyFactory.java_static_fields
            return PlatformKeyFactory.const_get(name, false) if PlatformKeyFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
autoload :Input, "org/allbinary/game/input/Input" unless const_defined?(:Input, false)
autoload :PCGameKey, "org/allbinary/game/input/PCGameKey" unless const_defined?(:PCGameKey, false)
autoload :PCKeyFactory, "org/allbinary/game/input/PCKeyFactory" unless const_defined?(:PCKeyFactory, false)

begin
    PlatformKeyFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

