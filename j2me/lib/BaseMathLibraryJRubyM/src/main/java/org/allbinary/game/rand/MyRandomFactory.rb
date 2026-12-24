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
# package org.allbinary.game.rand

require "java/lang/Object"
require "java/lang/JavaArithmetic"
# require "jsinterop/annotations/JsType"
# require "jsinterop/annotations/JsMethod"
# require "jsinterop/annotations/JsConstructor"

module ::Org; module Allbinary; module Game; module Rand

#Do not use in client code for money related things.
class MyRandomFactory
    attr_accessor :mathUtil, :rand

    def jfields_org_allbinary_game_rand_MyRandomFactory
        @mathUtil = ::Org::Allbinary::Logic::MathPackage::MathUtil.getInstance()
        @rand = nil unless instance_variable_defined?(:@rand)
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_rand_MyRandomFactory_instance
    end
    

    def initialize()
        jfields_org_allbinary_game_rand_MyRandomFactory
        @rand = ::JavaRuntime::Util::Random.new((::Time.now.to_f * 1000).to_i)
    end
    

    def setSeed(seed)
        @rand = ::JavaRuntime::Util::Random.new(seed)
    end
    

    def getNextInt(range)
        div = ((((((2147483647).java_idiv(range)) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        return ((@rand.nextInt()).java_idiv(div))
    end
    

    def getAbsoluteNextInt(range)
        return @mathUtil.abs(self.getNextInt(range))
    end
    

    def getAbsoluteNextIntAllowZero(range)
        if range == 0
            return 0
        else
            return @mathUtil.abs(self.getNextInt(range))
        end
    end
    

    def shuffle(intArray)
        self.shuffleTotal(intArray, ((((intArray.length * 7) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    end
    

    def shuffleTotal(intArray, shuffleTotal)
        size = intArray.length
        randomIndex = 0
        randomIndex2 = 0
        value = 0
        index = 0
        while index < shuffleTotal
            randomIndex = self.getAbsoluteNextIntAllowZero(size)
            randomIndex2 = self.getAbsoluteNextIntAllowZero(size)
            value = intArray[randomIndex]
            intArray[randomIndex] = intArray[randomIndex2]
            intArray[randomIndex2] = value
            index += 1
        end
    end
    

    def shuffle2(intArray, intArray2)
        self.shuffle2Total(intArray, intArray2, ((((intArray.length * 7) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    end
    

    def shuffle2Total(intArray, intArray2, shuffleTotal)
        size = intArray.length
        randomIndex = 0
        randomIndex2 = 0
        value = 0
        value2 = 0
        index = 0
        while index < shuffleTotal
            randomIndex = self.getAbsoluteNextIntAllowZero(size)
            randomIndex2 = self.getAbsoluteNextIntAllowZero(size)
            value = intArray[randomIndex]
            value2 = intArray2[randomIndex]
            intArray[randomIndex] = intArray[randomIndex2]
            intArray[randomIndex2] = value
            intArray2[randomIndex] = intArray2[randomIndex2]
            intArray2[randomIndex2] = value2
            index += 1
        end
    end
    

    def self.main(args)
        randomFactory = MyRandomFactory.getInstance()
        stringBuilder = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
        commonSeps = ::Org::Allbinary::StringPackage::CommonSeps.getInstance()
        size2 = 100
        index = 0
        while index < size2
            stringBuilder.appendint(randomFactory.getAbsoluteNextInt(3)).append(commonSeps.COMMA)
            index += 1
        end
        puts((stringBuilder.to_s).java_text)
        stringBuilder.delete(0, stringBuilder.length())
        intArray = (Array.new(52, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        intArray2 = (Array.new(52, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        size = intArray.length
        index = 0
        while index < size
            intArray[index] = index
            intArray2[index] = index
            index += 1
        end
        randomFactory.shuffle2(intArray, intArray2)
        index = 0
        while index < size
            stringBuilder.appendint(intArray[index]).append(commonSeps.COMMA)
            index += 1
        end
        puts((stringBuilder.to_s).java_text)
        stringBuilder.delete(0, stringBuilder.length())
        index = 0
        while index < size
            stringBuilder.appendint(intArray2[index]).append(commonSeps.COMMA)
            index += 1
        end
        puts((stringBuilder.to_s).java_text)
        found = false
        index = 0
        while index < size
            found = false
            index2 = 0
            while index2 < size
                if intArray[index2] == index
                    found = true
                end
                index2 += 1
            end
            if !(found)
                raise RuntimeError.new()
            end
            index += 1
        end
    end

    def self.instance()
        MyRandomFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_rand_MyRandomFactory_instance) ? @@jfields_org_allbinary_game_rand_MyRandomFactory_instance : nil
    end

    def self.instance=(value)
        MyRandomFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_rand_MyRandomFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_rand_MyRandomFactory_instance = MyRandomFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            MyRandomFactory.java_static_fields
            return MyRandomFactory.const_get(name, false) if MyRandomFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::JavaRuntime; module Util; autoload :Random, "java/util/Random" unless const_defined?(:Random, false); end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :MathUtil, "org/allbinary/logic/math/MathUtil" unless const_defined?(:MathUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
require "java/lang/System"

begin
    MyRandomFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

