# frozen_string_literal: true

module WorkloadPaths
  class Path5027
    INDEX = 5027
    MODEL_OFFSETS = [111, 106, 26, 30, 147, 133].freeze
    SALT = 35252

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
