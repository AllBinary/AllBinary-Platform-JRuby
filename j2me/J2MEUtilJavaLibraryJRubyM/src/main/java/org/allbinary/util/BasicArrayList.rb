# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.util

require "java/lang/Object"
# require "jsinterop/annotations/JsType"
# require "jsinterop/annotations/JsMethod"
# require "jsinterop/annotations/JsConstructor"
# require "jsinterop/annotations/JsProperty"

module ::Org; module Allbinary; module Util

#This is a very fast and simple resizable list.
class BasicArrayList
    attr_accessor :arrayUtil, :objectArray, :currentIndex

    def jfields_org_allbinary_util_BasicArrayList
        @arrayUtil = ArrayUtil.getInstance()
        @objectArray = nil unless instance_variable_defined?(:@objectArray)
        @currentIndex = 0
    end
    

    def initialize(objectArray)
        jfields_org_allbinary_util_BasicArrayList
        @objectArray = objectArray
    end
    

    def addAt(index, element)
        if index > @currentIndex || index < 0
            stringBuffer = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
            stringBuffer.append(::Org::Allbinary::StringPackage::CommonLabels.getInstance().INDEX_LABEL)
            stringBuffer.appendint(index)
            stringBuffer.append(SIZE)
            stringBuffer.appendint(@currentIndex)
            raise IndexError.new(stringBuffer.to_s)
        end
        self.ensureCapacity(@currentIndex + 1)
        ::JavaRuntime::Lang::System.arraycopy(@objectArray, index, @objectArray, index + 1, @currentIndex - index)
        @objectArray[index] = element
        @currentIndex += 1
    end
    

    def add(anyType)
        self.ensureCapacity(@currentIndex + 1)
        @objectArray[((@currentIndex += 1) - 1)] = anyType
        return true
    end
    

    def removeAt(index)
        if index >= @currentIndex
            stringBuffer = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
            stringBuffer.append(::Org::Allbinary::StringPackage::CommonLabels.getInstance().INDEX_LABEL)
            stringBuffer.appendint(index)
            stringBuffer.append(SIZE)
            stringBuffer.appendint(@currentIndex)
            raise IndexError.new(stringBuffer.to_s)
        end
        oldValue = @objectArray[index]
        numMoved = @currentIndex - index - 1
        if numMoved > 0
            ::JavaRuntime::Lang::System.arraycopy(@objectArray, index + 1, @objectArray, index, numMoved)
        end
        @objectArray[(@currentIndex -= 1)] = nil
        return oldValue
    end
    

    def remove(anyType)
        if anyType == nil
            (0...@currentIndex).each do |index|
                if @objectArray[index] == nil
                    numMoved = @currentIndex - index - 1
                    if numMoved > 0
                        ::JavaRuntime::Lang::System.arraycopy(@objectArray, index + 1, @objectArray, index, numMoved)
                    end
                    @objectArray[(@currentIndex -= 1)] = nil
                    return true
                end
            end
        else
            (0...@currentIndex).each do |index|
                if anyType == @objectArray[index] || anyType.equals(@objectArray[index])
                    numMoved = @currentIndex - index - 1
                    if numMoved > 0
                        ::JavaRuntime::Lang::System.arraycopy(@objectArray, index + 1, @objectArray, index, numMoved)
                    end
                    @objectArray[(@currentIndex -= 1)] = nil
                    return true
                end
            end
        end
        return false
    end
    

    def removeAll2(list)
        result = true
        size = list.size()
        (0...size).each do |index|
            if self.remove(list.get(index))
            else
                result = false
            end
        end
        return result
    end
    

    def addAll2(list)
        self.ensureCapacity(@currentIndex + list.currentIndex)
        listSize = list.currentIndex
        (0...listSize).each do |index|
            @objectArray[((@currentIndex += 1) - 1)] = list.objectArray[index]
        end
        return true
    end
    

    def addAllList(list)
        newObjectArray = list.toArray()
        return self.addAll(newObjectArray)
    end
    

    def addAll(newObjectArray)
        numSize = newObjectArray.length
        self.ensureCapacity(@currentIndex + numSize)
        ::JavaRuntime::Lang::System.arraycopy(newObjectArray, 0, @objectArray, @currentIndex, numSize)
        @currentIndex += numSize
        return numSize != 0
    end
    

    def ensureCapacity(minSize)
        oldCapacity = @objectArray.length
        if minSize > oldCapacity
            newCapacity = ((oldCapacity * 3) >> 1) + 1
            if newCapacity < minSize
                newCapacity = minSize
            end
            @objectArray = @arrayUtil.copyOf(@objectArray, newCapacity)
        end
    end
    

    def trimToSize()
        oldCapacity = @objectArray.length
        if @currentIndex < oldCapacity
            @objectArray = @arrayUtil.copyOf(@objectArray, @currentIndex)
        end
    end
    

    def indexOf(anyType)
        if anyType == nil
            (0...@currentIndex).each do |i|
                if @objectArray[i] == nil
                    return i
                end
            end
        else
            (0...@currentIndex).each do |i|
                if anyType.equals(@objectArray[i])
                    return i
                end
            end
        end
        return -1
    end
    

    def lastIndexOf(anyType)
        if anyType == nil
            (@currentIndex - 1).step(0, -(1)) do |i|
                if @objectArray[i] == nil
                    return i
                end
            end
        else
            (@currentIndex - 1).step(0, -(1)) do |i|
                if anyType.equals(@objectArray[i])
                    return i
                end
            end
        end
        return -1
    end
    

    def get(index)
        if index >= @currentIndex
            stringBuffer = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
            stringBuffer.append(::Org::Allbinary::StringPackage::CommonLabels.getInstance().INDEX_LABEL)
            stringBuffer.appendint(index)
            stringBuffer.append(SIZE)
            stringBuffer.appendint(@currentIndex)
            raise IndexError.new(stringBuffer.to_s)
        end
        return @objectArray[index]
    end
    

    def set(index, element)
        if index >= @currentIndex
            stringBuffer = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
            stringBuffer.append(::Org::Allbinary::StringPackage::CommonLabels.getInstance().INDEX_LABEL)
            stringBuffer.appendint(index)
            stringBuffer.append(SIZE)
            stringBuffer.appendint(@currentIndex)
            raise IndexError.new(stringBuffer.to_s)
        end
        oldValue = @objectArray[index]
        @objectArray[index] = element
        return oldValue
    end
    

    def clear()
        (0...@currentIndex).each do |i|
            @objectArray[i] = nil
        end
        @currentIndex = 0
    end
    

    def size()
        return @currentIndex
    end
    

    def isEmpty()
        return @currentIndex == 0
    end
    

    def contains(anyType)
        return self.indexOf(anyType) >= 0
    end
    

    def toArray()
        return @arrayUtil.copyOf(@objectArray, @currentIndex)
    end
    

    def toArrayType(objectArray)
        if objectArray.length < @currentIndex
            return @arrayUtil.copyOfType(@objectArray, @currentIndex, objectArray.class)
        end
        ::JavaRuntime::Lang::System.arraycopy(@objectArray, 0, objectArray, 0, @currentIndex)
        if objectArray.length > @currentIndex
            objectArray[@currentIndex] = nil
        end
        return objectArray
    end
    

    def clone()
        size = self.size()
        list = BasicArrayListS.new(size)
        anyType = nil
        (0...size).each do |index|
            anyType = @objectArray[index]
            list.add(anyType)
        end
        return list
    end
    

    def toString()
        _COMMA_SEP = ::Org::Allbinary::StringPackage::CommonSeps.getInstance().COMMA_SEP
        stringBuffer = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
        (0...@currentIndex).each do |index|
            stringBuffer.append(@objectArray[index].to_s)
            stringBuffer.append(_COMMA_SEP)
        end
        return stringBuffer.to_s
    end
    alias_method :to_s, :toString

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:SIZE, ", Size: ")
        begin
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:SIZE].include?(name)
            BasicArrayList.java_static_fields
            return BasicArrayList.const_get(name, false) if BasicArrayList.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonLabels, "org/allbinary/string/CommonLabels" unless const_defined?(:CommonLabels, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
autoload :ArrayUtil, "org/allbinary/util/ArrayUtil" unless const_defined?(:ArrayUtil, false)
autoload :BasicArrayListS, "org/allbinary/util/BasicArrayListS" unless const_defined?(:BasicArrayListS, false)
require "java/lang/System"

begin
    BasicArrayList.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

