# frozen_string_literal: true

module WorkloadPaths
  class Path0154
    INDEX = 154
    MODEL_OFFSETS = [73, 192, 153, 99, 160, 89].freeze
    SALT = 97782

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
