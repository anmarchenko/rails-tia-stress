# frozen_string_literal: true

module WorkloadPaths
  class Path5053
    INDEX = 5053
    MODEL_OFFSETS = [108, 3, 111, 52, 93, 187].freeze
    SALT = 62157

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
