# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.util

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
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
            raise ::JavaRuntime::Lang::IndexOutOfBoundsException.new(stringBuffer.to_s)
        end
        self.ensureCapacity(((((@currentIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        ::JavaRuntime::Lang::System.arraycopy(@objectArray, index, @objectArray, ((((index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((@currentIndex - index) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        @objectArray[index] = element
        @currentIndex = ((((@currentIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    def add(anyType)
        self.ensureCapacity(((((@currentIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        (java_aN66624 = @objectArray; java_iN66624 = (jp = @currentIndex; @currentIndex = ((((@currentIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp); java_aN66624[java_iN66624] = anyType)
        return true
    end
    

    def removeAt(index)
        if index >= @currentIndex
            stringBuffer = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
            stringBuffer.append(::Org::Allbinary::StringPackage::CommonLabels.getInstance().INDEX_LABEL)
            stringBuffer.appendint(index)
            stringBuffer.append(SIZE)
            stringBuffer.appendint(@currentIndex)
            raise ::JavaRuntime::Lang::IndexOutOfBoundsException.new(stringBuffer.to_s)
        end
        oldValue = @objectArray[index]
        numMoved = ((((@currentIndex - index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if numMoved > 0
            ::JavaRuntime::Lang::System.arraycopy(@objectArray, ((((index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @objectArray, index, numMoved)
        end
        (java_aN67230 = @objectArray; java_iN67230 = (@currentIndex = ((((@currentIndex - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)); java_aN67230[java_iN67230] = nil)
        return oldValue
    end
    

    def remove(anyType)
        if anyType == nil
            index = 0
            while index < @currentIndex
                if @objectArray[index] == nil
                    numMoved = ((((@currentIndex - index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if numMoved > 0
                        ::JavaRuntime::Lang::System.arraycopy(@objectArray, ((((index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @objectArray, index, numMoved)
                    end
                    (java_aN67991 = @objectArray; java_iN67991 = (@currentIndex = ((((@currentIndex - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)); java_aN67991[java_iN67991] = nil)
                    return true
                end
                index += 1
            end
        else
            index = 0
            while index < @currentIndex
                if anyType == @objectArray[index] || anyType.equals(@objectArray[index])
                    numMoved = ((((@currentIndex - index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if numMoved > 0
                        ::JavaRuntime::Lang::System.arraycopy(@objectArray, ((((index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @objectArray, index, numMoved)
                    end
                    (java_aN67641 = @objectArray; java_iN67641 = (@currentIndex = ((((@currentIndex - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)); java_aN67641[java_iN67641] = nil)
                    return true
                end
                index += 1
            end
        end
        return false
    end
    

    def removeAll2(list)
        result = true
        size = list.size()
        index = 0
        while index < size
            if self.remove(list.get(index))
            else
                result = false
            end
            index += 1
        end
        return result
    end
    

    def addAll2(list)
        self.ensureCapacity(((((@currentIndex + list.currentIndex) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        listSize = list.currentIndex
        index = 0
        while index < listSize
            (java_aN68585 = @objectArray; java_iN68585 = (jp = @currentIndex; @currentIndex = ((((@currentIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp); java_aN68585[java_iN68585] = list.objectArray[index])
            index += 1
        end
        return true
    end
    

    def addAllList(list)
        newObjectArray = list.toArray()
        return self.addAll(newObjectArray)
    end
    

    def addAll(newObjectArray)
        numSize = newObjectArray.length
        self.ensureCapacity(((((@currentIndex + numSize) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        ::JavaRuntime::Lang::System.arraycopy(newObjectArray, 0, @objectArray, @currentIndex, numSize)
        @currentIndex = ((((@currentIndex + numSize) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        return numSize != 0
    end
    

    def ensureCapacity(minSize)
        oldCapacity = @objectArray.length
        if minSize > oldCapacity
            newCapacity = (((((((((((oldCapacity * 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) >> ((1) & 31)) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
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
            i = 0
            while i < @currentIndex
                if @objectArray[i] == nil
                    return i
                end
                i += 1
            end
        else
            i = 0
            while i < @currentIndex
                if anyType.equals(@objectArray[i])
                    return i
                end
                i += 1
            end
        end
        return -1
    end
    

    def lastIndexOf(anyType)
        if anyType == nil
            i = ((((@currentIndex - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            while i >= 0
                if @objectArray[i] == nil
                    return i
                end
                i = ((((i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
        else
            i = ((((@currentIndex - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            while i >= 0
                if anyType.equals(@objectArray[i])
                    return i
                end
                i = ((((i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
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
            raise ::JavaRuntime::Lang::IndexOutOfBoundsException.new(stringBuffer.to_s)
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
            raise ::JavaRuntime::Lang::IndexOutOfBoundsException.new(stringBuffer.to_s)
        end
        oldValue = @objectArray[index]
        @objectArray[index] = element
        return oldValue
    end
    

    def clear()
        i = 0
        while i < @currentIndex
            @objectArray[i] = nil
            i += 1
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
        index = 0
        while index < size
            anyType = @objectArray[index]
            list.add(anyType)
            index += 1
        end
        return list
    end
    

    def toString()
        _COMMA_SEP = ::Org::Allbinary::StringPackage::CommonSeps.getInstance().COMMA_SEP
        stringBuffer = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
        index = 0
        while index < @currentIndex
            stringBuffer.append(@objectArray[index].to_s)
            stringBuffer.append(_COMMA_SEP)
            index += 1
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

