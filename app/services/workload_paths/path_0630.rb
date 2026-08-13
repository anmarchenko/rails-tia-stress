# frozen_string_literal: true

module WorkloadPaths
  class Path0630
    INDEX = 630
    MODEL_OFFSETS = [29, 90, 63, 20, 40, 151, 47, 186, 97].freeze
    SALT = 86357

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
