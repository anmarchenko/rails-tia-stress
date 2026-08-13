# frozen_string_literal: true

module WorkloadPaths
  class Path0375
    INDEX = 375
    MODEL_OFFSETS = [1, 19, 27, 53, 174, 14, 61, 94, 146, 3].freeze
    SALT = 91309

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
