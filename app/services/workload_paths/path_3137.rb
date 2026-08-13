# frozen_string_literal: true

module WorkloadPaths
  class Path3137
    INDEX = 3137
    MODEL_OFFSETS = [10, 72, 127, 196, 18, 66, 138, 133, 136, 105, 181].freeze
    SALT = 57126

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
