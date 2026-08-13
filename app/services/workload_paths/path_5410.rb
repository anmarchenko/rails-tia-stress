# frozen_string_literal: true

module WorkloadPaths
  class Path5410
    INDEX = 5410
    MODEL_OFFSETS = [68, 55, 171, 9, 185].freeze
    SALT = 91751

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
