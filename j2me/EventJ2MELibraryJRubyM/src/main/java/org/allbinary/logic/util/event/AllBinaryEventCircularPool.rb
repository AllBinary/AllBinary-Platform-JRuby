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
# package org.allbinary.logic.util.event

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/logic/util/cache/BaseCircularPool"

module ::Org; module Allbinary; module Logic; module Util; module Event

class AllBinaryEventCircularPool < ::Org::Allbinary::Logic::Util::Cache::BaseCircularPool
    

    def initialize(max)
        super()
        @OBJECT_ARRAY = Array.new(max, nil)
        @circularIndexUtil = ::Org::Allbinary::Util::CircularIndexUtil.createInstance(max)
    end
    

    def initAllBinaryEventCircularPool(allBinaryEventObjectFactoryInterface)
        @circularIndexUtil.setIndex(0)
        size = @circularIndexUtil.getSize()
        index = 0
        while index < size
            @OBJECT_ARRAY[index] = allBinaryEventObjectFactoryInterface.getInstance()
            index += 1
        end
    end
    java_overload :initAllBinaryEventCircularPool, 1, -> { [AllBinaryEventObjectFactoryInterface] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(AllBinaryEventObjectFactoryInterface)) end
end

module ::Org; module Allbinary; module Util; autoload :CircularIndexUtil, "org/allbinary/util/CircularIndexUtil" unless const_defined?(:CircularIndexUtil, false); end; end; end
autoload :AllBinaryEventObjectFactoryInterface, "org/allbinary/logic/util/event/AllBinaryEventObjectFactoryInterface" unless const_defined?(:AllBinaryEventObjectFactoryInterface, false)

end; end; end; end; end

