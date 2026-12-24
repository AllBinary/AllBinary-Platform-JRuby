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
# package org.allbinary.logic.io

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "java/io/DataInputStream"

module ::Org; module Allbinary; module Logic; module Io

class AbDataInputStream < ::JavaRuntime::Io::DataInputStream
    

    def initialize(out)
        super(out)
    end
end

module ::JavaRuntime; module Io; autoload :InputStream, "java/io/InputStream" unless const_defined?(:InputStream, false); end; end

end; end; end; end

