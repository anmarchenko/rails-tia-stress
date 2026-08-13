# frozen_string_literal: true

module WorkloadPaths
  class Path4436
    INDEX = 4436
    MODEL_OFFSETS = [114, 161, 141, 67, 79, 179, 143, 194, 35].freeze
    SALT = 20242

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
