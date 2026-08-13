# frozen_string_literal: true

module WorkloadPaths
  class Path3610
    INDEX = 3610
    MODEL_OFFSETS = [168, 69, 70, 15, 110, 155, 185, 82, 9, 57, 118].freeze
    SALT = 76870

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
