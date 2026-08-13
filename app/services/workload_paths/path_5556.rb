# frozen_string_literal: true

module WorkloadPaths
  class Path5556
    INDEX = 5556
    MODEL_OFFSETS = [63, 132, 80, 184, 91, 155, 170].freeze
    SALT = 39741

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
