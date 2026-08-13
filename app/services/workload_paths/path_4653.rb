# frozen_string_literal: true

module WorkloadPaths
  class Path4653
    INDEX = 4653
    MODEL_OFFSETS = [70, 87, 144, 59, 52, 197, 156, 26, 145, 3, 91, 120].freeze
    SALT = 64397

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
