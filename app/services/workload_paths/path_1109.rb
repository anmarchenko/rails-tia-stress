# frozen_string_literal: true

module WorkloadPaths
  class Path1109
    INDEX = 1109
    MODEL_OFFSETS = [108, 142, 29, 16, 55, 169, 115, 39, 94, 64, 187].freeze
    SALT = 92667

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
