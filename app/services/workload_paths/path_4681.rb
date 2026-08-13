# frozen_string_literal: true

module WorkloadPaths
  class Path4681
    INDEX = 4681
    MODEL_OFFSETS = [24, 125, 165, 56, 38, 116, 80, 59, 152, 148, 179].freeze
    SALT = 81331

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
