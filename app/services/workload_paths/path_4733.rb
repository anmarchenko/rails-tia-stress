# frozen_string_literal: true

module WorkloadPaths
  class Path4733
    INDEX = 4733
    MODEL_OFFSETS = [170, 132, 120, 142, 111, 178, 26, 82, 154].freeze
    SALT = 42171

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
