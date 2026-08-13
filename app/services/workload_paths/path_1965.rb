# frozen_string_literal: true

module WorkloadPaths
  class Path1965
    INDEX = 1965
    MODEL_OFFSETS = [92, 106, 30, 164, 23, 169, 84, 29, 72, 70].freeze
    SALT = 98300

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
