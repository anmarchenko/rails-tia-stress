# frozen_string_literal: true

module WorkloadPaths
  class Path3885
    INDEX = 3885
    MODEL_OFFSETS = [35, 24, 70, 85, 140, 152, 164, 163, 84, 178, 162, 33].freeze
    SALT = 74737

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
