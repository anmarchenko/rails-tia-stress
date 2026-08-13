# frozen_string_literal: true

module WorkloadPaths
  class Path5162
    INDEX = 5162
    MODEL_OFFSETS = [198, 146, 166, 4, 56, 110, 44, 79, 161, 87, 8].freeze
    SALT = 10891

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
