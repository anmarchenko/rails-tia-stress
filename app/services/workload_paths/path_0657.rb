# frozen_string_literal: true

module WorkloadPaths
  class Path0657
    INDEX = 657
    MODEL_OFFSETS = [14, 138, 165, 4, 71, 56, 98, 3].freeze
    SALT = 17335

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
