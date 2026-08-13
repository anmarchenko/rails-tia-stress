# frozen_string_literal: true

module WorkloadPaths
  class Path4607
    INDEX = 4607
    MODEL_OFFSETS = [35, 195, 127, 167, 132, 6].freeze
    SALT = 22547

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
