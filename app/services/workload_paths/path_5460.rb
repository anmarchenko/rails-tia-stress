# frozen_string_literal: true

module WorkloadPaths
  class Path5460
    INDEX = 5460
    MODEL_OFFSETS = [48, 138, 28, 59, 50, 137, 46].freeze
    SALT = 49937

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
