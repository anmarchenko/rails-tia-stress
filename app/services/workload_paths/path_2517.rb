# frozen_string_literal: true

module WorkloadPaths
  class Path2517
    INDEX = 2517
    MODEL_OFFSETS = [182, 188, 165, 156, 17, 116, 83, 78, 16, 120, 129, 158].freeze
    SALT = 10971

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
