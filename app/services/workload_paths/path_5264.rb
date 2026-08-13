# frozen_string_literal: true

module WorkloadPaths
  class Path5264
    INDEX = 5264
    MODEL_OFFSETS = [141, 63, 116, 40, 167, 164, 118, 57, 49, 93, 71].freeze
    SALT = 80429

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
