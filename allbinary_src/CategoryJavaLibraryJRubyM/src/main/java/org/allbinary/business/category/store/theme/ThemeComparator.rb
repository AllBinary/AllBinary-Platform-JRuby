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
# package org.allbinary.business.category.store.theme

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "java/util/Comparator"

module ::Org; module Allbinary; module Business; module Category; module Store; module Theme

class ThemeComparator
    include ::JavaRuntime::Util::Comparator
    

    def initialize()
    end
    

    def compare(anyType, object2)
        string = anyType
        string2 = object2
        return (string <=> string2)
    end
    java_overload :compare, 2
end

end; end; end; end; end; end

