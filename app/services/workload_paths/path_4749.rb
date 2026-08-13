# frozen_string_literal: true

module WorkloadPaths
  class Path4749
    INDEX = 4749
    MODEL_OFFSETS = [74, 105, 148, 77, 135, 40, 28, 192, 88, 118, 179].freeze
    SALT = 82226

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
