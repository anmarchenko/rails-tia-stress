# frozen_string_literal: true

module WorkloadPaths
  class Path5522
    INDEX = 5522
    MODEL_OFFSETS = [24, 121, 90, 153, 79, 166, 96].freeze
    SALT = 87892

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
