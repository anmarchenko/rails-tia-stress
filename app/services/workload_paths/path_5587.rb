# frozen_string_literal: true

module WorkloadPaths
  class Path5587
    INDEX = 5587
    MODEL_OFFSETS = [85, 192, 47, 188, 167, 186, 25, 169, 3, 87, 127, 53].freeze
    SALT = 76686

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
