# frozen_string_literal: true

module WorkloadPaths
  class Path5761
    INDEX = 5761
    MODEL_OFFSETS = [70, 95, 187, 166, 152, 153, 154, 160, 97, 182, 106, 19].freeze
    SALT = 52632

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
