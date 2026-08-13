# frozen_string_literal: true

module WorkloadPaths
  class Path0474
    INDEX = 474
    MODEL_OFFSETS = [85, 194, 139, 146, 154, 73, 11, 35, 178, 74, 56, 106].freeze
    SALT = 73415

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
