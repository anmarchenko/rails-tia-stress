# frozen_string_literal: true

module WorkloadPaths
  class Path4633
    INDEX = 4633
    MODEL_OFFSETS = [160, 41, 32, 115, 190, 131, 57].freeze
    SALT = 81918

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
