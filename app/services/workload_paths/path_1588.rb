# frozen_string_literal: true

module WorkloadPaths
  class Path1588
    INDEX = 1588
    MODEL_OFFSETS = [108, 17, 97, 109, 114, 31, 2, 54, 187, 119].freeze
    SALT = 58165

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
