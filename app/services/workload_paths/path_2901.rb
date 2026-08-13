# frozen_string_literal: true

module WorkloadPaths
  class Path2901
    INDEX = 2901
    MODEL_OFFSETS = [144, 87, 39, 97, 130, 86, 100, 62, 12].freeze
    SALT = 57439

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
