# frozen_string_literal: true

module WorkloadPaths
  class Path5114
    INDEX = 5114
    MODEL_OFFSETS = [113, 151, 123, 86, 82, 84, 168, 177, 69, 128].freeze
    SALT = 50399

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
