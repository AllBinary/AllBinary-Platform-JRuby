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
# package admin.tags

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "admin/tags/TableTag"

module ::Admin; module Tags

class PaymentTransactionResultTag < TableTag
    

    def initialize()
        super()
        self.setTagHelperFactory(::Admin::Taghelpers::PaymentTransactionResultHelperFactory.new())
        self.setTagRequestHelperFactory(::Admin::Taghelpers::PaymentTransactionResultHelperFactory.new())
    end
end

module ::Admin; module Taghelpers; autoload :PaymentTransactionResultHelperFactory, "admin/taghelpers/PaymentTransactionResultHelperFactory" unless const_defined?(:PaymentTransactionResultHelperFactory, false); end; end

end; end

