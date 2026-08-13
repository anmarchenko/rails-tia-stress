# frozen_string_literal: true

module WorkloadPaths
  class Path5484
    INDEX = 5484
    MODEL_OFFSETS = [10, 36, 175, 49, 87, 83, 152, 131, 46, 47, 107].freeze
    SALT = 79623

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
