# frozen_string_literal: true

module WorkloadPaths
  class Path4448
    INDEX = 4448
    MODEL_OFFSETS = [21, 47, 40, 197, 18, 58].freeze
    SALT = 44609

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
