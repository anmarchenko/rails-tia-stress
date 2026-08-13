# frozen_string_literal: true

module WorkloadPaths
  class Path3896
    INDEX = 3896
    MODEL_OFFSETS = [95, 34, 51, 72, 27, 169].freeze
    SALT = 57165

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
